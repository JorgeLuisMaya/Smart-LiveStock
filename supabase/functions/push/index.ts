import { withSupabase } from 'npm:@supabase/server@^1'
import { JWT } from 'npm:google-auth-library@^10'
import serviceAccount from '../service-account.json' with { type: 'json' }

interface Notification {
  id: string
  user_id: string
  body: string
}

interface WebhookPayload {
  type: 'INSERT'
  table: string
  record: Notification
  schema: 'public'
}

// Triggered by a Database Webhook, which authenticates with a secret key.
export default {
  fetch: withSupabase({ auth: 'secret' }, async (req, ctx) => {
    const payload: WebhookPayload = await req.json()

    // Get the FCM token of the user who owns this notification.
    const { data, error } = await ctx.supabaseAdmin
      .from('profiles')
      .select('fcm_token, allowed_notifications')
      .eq('id', payload.record.user_id)
      .maybeSingle()

    // If the user doesn't have notifications enabled or isn't signed in, the notification doesn't get sent.
    if (!data || !data.fcm_token || !data.allowed_notifications) {
      return Response.json({
        message: 'User has notifications disabled or does not have FCM token.',
      })
    }

    const fcmToken = data.fcm_token as string

    const accessToken = await getAccessToken({
      clientEmail: serviceAccount.client_email,
      privateKey: serviceAccount.private_key,
    })

    // Notification gets sent through FCM.
    const res = await fetch(
      `https://fcm.googleapis.com/v1/projects/${serviceAccount.project_id}/messages:send`,
      {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${accessToken}`,
        },
        body: JSON.stringify({
          message: {
            token: fcmToken,
            notification: {
              title: 'Notification from Supabase',
              body: payload.record.body,
            },
          },
        }),
      }
    )
    const resData = await res.json()
    if (res.status < 200 || 299 < res.status) {
      throw resData
    }

    return Response.json(resData)
  }),
}

const getAccessToken = ({
  clientEmail,
  privateKey,
}: {
  clientEmail: string
  privateKey: string
}): Promise<string> => {
  return new Promise((resolve, reject) => {
    const jwtClient = new JWT({
      email: clientEmail,
      key: privateKey,
      scopes: ['https://www.googleapis.com/auth/firebase.messaging',],
    })
    jwtClient.authorize((err, tokens) => {
      if (err) {
        reject(err)
        return
      }
      if (!tokens?.access_token) {
        reject(new Error('Could not obtain Firebase access token.'))
        return
      }
      resolve(tokens.access_token)
    })
  })
}

const functions = require('firebase-functions');
const admin = require('firebase-admin');
const sgMail = require('@sendgrid/mail');

admin.initializeApp();
sgMail.setApiKey(functions.config().sendgrid.key); // Set in Firebase config

// Function to send reminder
async function sendReminder(appointment, reminderType) {
  const customerEmail = appointment.customerEmail;
  const customerName = appointment.customerName;
  const businessName = 'Your Business'; // TODO: Get from user doc
  const dateTime = new Date(appointment.dateTime.seconds * 1000).toLocaleString();

  const subject = `Appointment Reminder - ${businessName}`;
  const text = `Hi ${customerName},\n\nThis is a reminder for your appointment at ${businessName} on ${dateTime}.\n\nThank you!`;

  const msg = {
    to: customerEmail,
    from: 'noreply@yourdomain.com', // Replace with your verified sender
    subject: subject,
    text: text,
  };

  try {
    await sgMail.send(msg);
    console.log('Email sent to', customerEmail);
  } catch (error) {
    console.error('Error sending email:', error);
  }
}

// Trigger on appointment create/update
exports.onAppointmentWrite = functions.firestore
  .document('users/{userId}/appointments/{appointmentId}')
  .onWrite(async (change, context) => {
    const appointment = change.after.data();
    if (!appointment) return; // Deleted

    const now = new Date();
    const appointmentTime = new Date(appointment.dateTime.seconds * 1000);
    const timeDiff24h = appointmentTime.getTime() - now.getTime() - 24 * 60 * 60 * 1000;
    const timeDiff1h = appointmentTime.getTime() - now.getTime() - 60 * 60 * 1000;

    // Schedule 24h reminder if not sent
    if (!appointment.reminderSent24h && timeDiff24h <= 0 && timeDiff24h > -60 * 60 * 1000) {
      await sendReminder(appointment, '24h');
      await change.after.ref.update({ reminderSent24h: true });
    }

    // Schedule 1h reminder if not sent
    if (!appointment.reminderSent1h && timeDiff1h <= 0 && timeDiff1h > -60 * 60 * 1000) {
      await sendReminder(appointment, '1h');
      await change.after.ref.update({ reminderSent1h: true });
    }

    // Send push to business owner
    const userDoc = await admin.firestore().collection('users').doc(context.params.userId).get();
    const fcmToken = userDoc.data().fcmToken;
    if (fcmToken) {
      const message = {
        notification: {
          title: 'New Appointment',
          body: `Appointment with ${appointment.customerName} scheduled.`,
        },
        token: fcmToken,
      };
      await admin.messaging().send(message);
    }
  });
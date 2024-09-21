# Functions and variables shared by all programs in the folder
import datetime, smtplib, threading, redis, json, random, pymongo, threading
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.mime.base import MIMEBase
from email import encoders
from email.header import Header
from email.utils import formataddr
from config import *
import logging

# Redis client
client = redis.Redis(host=REDIS_HOST, port=REDIS_PORT, password=REDIS_PASSWORD)

# client = redis.Redis(
#     host="redis-12413.c1.ap-southeast-1-1.ec2.redns.redis-cloud.com", port=12413,
#     username="default", # use your Redis user. More info https://redis.io/docs/latest/operate/oss_and_stack/management/security/acl/
#     password="3yPzE0ZIPZPDAmbqFrmGrBxv7IcySJG7", # use your Redis password
#     ssl=True,
#     ssl_cert_reqs="required",
#     ssl_certfile="/opt/app-root/src/tls/tls.crt",
#     ssl_keyfile="/opt/app-root/src/tls/tls.key",
#     ssl_ca_certs="/opt/app-root/src/tls/ca.crt",
# )

""" Functions """
# Function to send an email
def send_email(recipient_email, subject, message, cc_emails=[], bcc_emails=[], attachment_file=None, file_name=None):
    # Set email header
    msg = MIMEMultipart()
    msg['From'] = formataddr((str(Header(SOURCE_EMAIL_NAME, 'utf-8')), SOURCE_EMAIL))
    msg['To'] = recipient_email
    msg['Subject'] = subject

    # Add CC recipients if provided
    if cc_emails:
        msg['Cc'] = ', '.join(cc_emails)

    # Set email footer
    email_footer = f"<br><br><hr><p><i>An automated message sent by JioTogether on {datetime.datetime.now().strftime('%a %d %b %Y %H:%M:%S')}</i></p>"

    # Set email message
    msg.attach(MIMEText(message + email_footer, 'html'))

    # Attach file if provided
    if attachment_file:
        with open(attachment_file, 'rb') as file:
            part = MIMEBase('application', 'octet-stream')
            part.set_payload(file.read())
            encoders.encode_base64(part)
            part.add_header('Content-Disposition', f'attachment; filename={file_name}')
            msg.attach(part)

    text = msg.as_string()
    # Initialise server
    server = None
    try:
        # Start SMTP server
        server = smtplib.SMTP_SSL('smtp.gmail.com', 465)
    
        # Login to server
        server.login(SOURCE_EMAIL, SOURCE_EMAIL_PASSWORD)
        # Send email
        all_recipients = [recipient_email]
        if cc_emails:
            all_recipients.extend(cc_emails)
        if bcc_emails:
            all_recipients.extend(bcc_emails)
        server.sendmail(SOURCE_EMAIL, all_recipients, text)
        email_sent = True
        # Close server regardless of whether the email was sent successfully or not
        server.quit()
    except Exception as error:
        print(f"Error sending email: {error}")  # Log the error for debugging
        email_sent = False
    finally:
        return email_sent

# Function to add a new entry and publish the data as JSON
def add_entry(key, sender, recipient, subject, message):
    logging.info(f"Received - Key: {key}, Sender: {sender}, Recipient: {recipient}, Subject: {subject}, Message: {message}")
    if message is None:
        message = ""
    # Convert the entry to a JSON string
    entry_json = json.dumps({
        'key': key,
        "sender": sender,
        "recipient": recipient,
        "subject": subject,
        "message": message.replace('\n', '<br>')
    })
    # Add key-value to Redis
    client.set(key, entry_json)
    # Publish the JSON string to the channel
    client.publish('jiotogether', entry_json)

# Function to subscribe and listen to the channel
def listen_for_new_entries():
    pubsub = client.pubsub()
    pubsub.subscribe('jiotogether')
    print("Listening for new entries...")
    for message in pubsub.listen():
        if message['type'] == 'message':
            # Parse request
            request = json.loads(message['data'])
            redis_key = request['key']
            sender = request['sender']
            recipient = request['recipient']
            subject = request['subject']
            message = request['message'] + f"<br><br><p><i>{sender}</i>"
            message = message.replace('\n', '<br>')
            print("Detected new entry!", request)
            
            if(recipient == '*'):
                # Send to all recipients
                # Connect to MongoDB
                mongo_client = pymongo.MongoClient(CONN_URL)
                db = mongo_client[DATABASE]
                user_emails = [str(user["email"]) for user in db.User.find({"role": 1})]
                user_emails = ['ptrpfa@gmail.com', '2200959@sit.singaporetech.edu.sg']
                # Create a thread to send the email
                email_thread = threading.Thread(
                    target=send_email, 
                    args=(SOURCE_EMAIL, subject, message),
                    kwargs={'bcc_emails': user_emails}
                )
            else:
                # Create a thread to send the email
                email_thread = threading.Thread(
                    target=send_email, 
                    args=(recipient, subject, message)
                )
            client.delete(redis_key)
            email_thread.start()
            print(f"Server active threads: {threading.active_count()}")
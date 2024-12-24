# Functions and variables shared by all programs in the folder
import pickle, os, json, hashlib, re, requests, uuid, zipfile, datetime, smtplib, threading
import matplotlib
import matplotlib.pyplot as plt
from config import *
from openpyxl import Workbook
from openpyxl.styles import Font, Border, Side, PatternFill, Alignment
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.mime.base import MIMEBase
from email import encoders
from email.header import Header
from email.utils import formataddr
from collections import Counter
from wordcloud import WordCloud

""" Functions """
# Function to serialise an object into a pickle file
def save_to_pickle(file_path, save_data):
    with open(file_path, 'wb') as file:
        pickle.dump(save_data, file)

# Function to deserialise a pickle file
def load_from_pickle(file_path):
    with open(file_path, 'rb') as file:
        loaded_data = pickle.load(file)
    return loaded_data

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

    # Add BCC recipients if provided
    if bcc_emails:
        msg['Bcc'] = ', '.join(bcc_emails)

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

# Function to send an email asynchronously
def send_email_async(recipient_email, subject, message, file, file_name):    
    # Create a thread to send the email
    email_thread = threading.Thread(
        target=send_email, 
        args=(recipient_email, subject, message),
        kwargs={'attachment_file': file, 'file_name': file_name}
    )
    email_thread.start()
    print(f"Server active threads: {threading.active_count()}")
    
# Function to calculate the SHA256 hash of a file or string
def get_hash(object):
    # Calculate hash of string
    sha512 = hashlib.sha512()
    sha512.update(object.encode())
    return sha512.hexdigest()

# Function to upload an asset to the NVCF API
def upload_asset(input, description):
    assets_url = "https://api.nvcf.nvidia.com/v2/nvcf/assets"

    headers = {
        "Authorization": f"Bearer {NVAPI}",
        "Content-Type": "application/json",
        "accept": "application/json",
    }

    s3_headers = {
        "x-amz-meta-nvcf-asset-description": description,
        "content-type": f"image/jpeg",
    }

    payload = {"contentType": f"image/jpeg", "description": description}

    response = requests.post(assets_url, headers=headers, json=payload, timeout=30)

    response.raise_for_status()

    asset_url = response.json()["uploadUrl"]
    asset_id = response.json()["assetId"]

    response = requests.put(
        asset_url,
        data=input,
        headers=s3_headers,
        timeout=300,
    )

    response.raise_for_status()
    return uuid.UUID(asset_id)

# Function to extract hours and minutes
def extract_duration(duration):
    hours, minutes = 0, 0
    parts = duration.split()
    for part in parts:
        if 'h' in part:
            hours = int(part.replace('h', ''))
        elif 'm' in part:
            minutes = int(part.replace('m', ''))
    return hours, minutes

# Function to compute statistics
def compute_statistics(df):
    activities = len(df)
    # Attendees
    participation_rate = float(df['participation_rate'].mean().round(2))
    attendance_rate = float(df['attendance_rate'].mean().round(2))
    no_show_rate = float(df['no_show_rate'].mean().round(2))
    # Volunteers
    volunteer_rate = float(df['volunteer_rate'].mean().round(2))
    volunteer_attendance_rate = float(df['volunteer_attendance_rate'].mean().round(2))
    volunteer_no_show_rate = float(df['volunteer_no_show_rate'].mean().round(2))
    # Miscellaneous
    rating = float(df['rating'].mean().round(2))
    total_mins = float((df['hours'].mean().round(2) * 60) + df['minutes'].mean().round(2))
    duration = f"{int(total_mins // 60)} hour{'s' if (total_mins // 60) > 0 else ''} {int(total_mins % 60)} minute{'s' if (int(total_mins % 60)) > 0 else ''}"
    return {'count': activities, 'participation_rate': participation_rate, 'attendance_rate': attendance_rate, 'no_show_rate': no_show_rate, 'volunteer_rate': volunteer_rate, 'volunteer_attendance_rate': volunteer_attendance_rate, 'volunteer_no_show_rate': volunteer_no_show_rate, 'rating': rating, 'duration': duration}

# Function to adjust cell width for excel sheets
def adjust_sheet_width(worksheet):
    # Set the zoom level
    worksheet.sheet_view.zoomScale = 120
    
    thin_border = Border(left=Side(style='thin'),
                        right=Side(style='thin'),
                        top=Side(style='thin'),
                        bottom=Side(style='thin'))
    
    # Get max width for each column
    dict_max_width = {}
    for col in worksheet.iter_cols():
        max_length = 0
        for cell in col:
            try:
                if len(str(cell.value).strip()) > max_length:
                    max_length = len(cell.value) + 2
            except:
                pass
        dict_max_width[col[0].column_letter] = max_length

    # Apply cell formatting
    for row in worksheet.iter_rows(min_row=1, max_row=worksheet.max_row, min_col=1, max_col=worksheet.max_column):
        for cell in row:
            if(cell.value is not None):
                cell.border = thin_border  # Apply the thin border to each cell
                cell.alignment = Alignment(horizontal='left')
                
    # Adjust column width based on max width
    for column in worksheet.columns:
        for cell in column:
            worksheet.column_dimensions[cell.column_letter].width = dict_max_width[cell.column_letter]
        
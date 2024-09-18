import redis, json

# Redis client
client = redis.Redis(host="redis", port=6379, password="sF4pUOTxatAB41uv")

# Function to add a new entry and publish the data as JSON
def add_entry(key, sender, recipient, subject, message):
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

# Function to show all keys
def show_all_keys():
    keys = client.keys('*')  # Get all keys
    entries = {}
    for key in keys:
        # Fetch the value for each key
        value = client.get(key)
        if value:
            entries[key.decode('utf-8')] = json.loads(value)
    return entries

# Example usage
if __name__ == "__main__":
    # Add an entry
    add_entry('Meow', 'Alice', 'Bob', 'Hello', 'Hi Bob,\nHow are you?')
    
    # Show all keys
    all_entries = show_all_keys()
    print(all_entries)
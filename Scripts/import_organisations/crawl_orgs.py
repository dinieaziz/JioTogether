import json
from openai import OpenAI

# Path to the JSON file
file_path = 'active_ageing_centres.json'

# Read the JSON file into a Python variable
with open(file_path, 'r') as file:
    centres_data = json.load(file)

# Calculate the size of each split (in this case, 100 each for 300 elements)
split_size = len(centres_data) // 3  # 300 // 3 = 100

new_data = []

for centre in centres_data:
    print(centre['name'])
    prompt = f"{centre['name']} is an organisation in Singapore. Provide a basic description about the organisation. Return only a description of the organisation, without anything else."

    client = OpenAI(
        base_url = "https://integrate.api.nvidia.com/v1",
        api_key = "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"
    )
    completion = client.chat.completions.create(
        model="meta/llama-3.1-405b-instruct",
        messages=[{"role":"user","content": prompt}],
        temperature=0.2,
        top_p=0.7,
        max_tokens=1024,
        stream=False
    )
    centre['description'] = completion.choices[0].message.content
    new_data.append(centre)
    
# Path to save the JSON file
output_file = 'active_ageing_centresv2.json'

# Save the list to a JSON file
with open(output_file, 'w') as file:
    json.dump(new_data, file, indent=4)

print(len(new_data), 'centres have been updated and saved to', output_file)
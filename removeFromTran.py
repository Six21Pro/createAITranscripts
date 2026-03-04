
    
    
import sys
import re

input_file = sys.argv[1]

# Read with proper encoding
with open(input_file, "r", encoding="utf-16") as f:  # try utf-16 if weird chars appear
    content = f.read()

# Replace patterns
content = re.sub(r"Detecting language using up to the first 30 seconds\. Use `--language` to specify the language", 
                 "Transcript is AI generated. Please account for possible errors in spelling or transcription.", content)
content = re.sub(r"Detected language: English", " ", content)

# Write back using the same encoding
with open(input_file, "w", encoding="utf-16") as f:
    f.write(content)
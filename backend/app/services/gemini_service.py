import os
from dotenv import load_dotenv
from google import genai

# Load .env
load_dotenv()

# Create client
client = genai.Client(api_key=os.getenv("GEMINI_API_KEY"))


def generate_topic_content(topic: str):
    try:
        prompt = f"""
        Explain the topic "{topic}" for school students (6th to 10th).

        Return output strictly in JSON format with:
        - title
        - type (category / timeline / comparison / visual)
        - data

        Keep it simple and easy to visualize.
        """

        response = client.models.generate_content(
            model="gemini-2.0-flash",
            contents=prompt
        )

        print("AI RESPONSE:", response.text)

        return response.text

    except Exception as e:
        print("Gemini Error:", e)
        raise e

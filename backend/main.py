from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/topic/{topic_id}")
async def get_topic(topic_id: str):
    data = {
        "tenses": {
            "explanation": "Tenses show the time of an action.",
            "visual_type": "list",
            "items": ["Past (Finished)", "Present (Now)", "Future (Later)"]
        },
        "voice": {
            "explanation": "Voice shows if the subject is doing the action.",
            "visual_type": "comparison",
            "items": ["Active: Rama killed Ravana", "Passive: Ravana was killed by Rama"]
        },
        "prepositions": {
            "explanation": "Prepositions show position or direction.",
            "visual_type": "grid",
            "items": ["IN (Inside)", "ON (Top)", "UNDER (Below)", "BETWEEN (Middle)"]
        },
        "parts_of_speech": {
            "explanation": "The building blocks of sentences.",
            "visual_type": "list",
            "items": ["Noun (Name)", "Verb (Action)", "Adjective (Quality)"]
        }
    }
    return data.get(topic_id.lower(), {"error": "Topic not found"})

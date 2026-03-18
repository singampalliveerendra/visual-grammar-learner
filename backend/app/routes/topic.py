from fastapi import APIRouter
from app.services.gemini_service import generate_topic_content
from app.services.visual_mapper import get_visual_type

router = APIRouter()


@router.get("/topic/{name}")
def get_topic(name: str):
    topic = name.lower()

    visual_type = get_visual_type(topic)

    try:
        ai_response = generate_topic_content(name)

        return {
            "title": name,
            "type": visual_type,
            "data": ai_response
        }

    except Exception as e:
        print("Using fallback due to:", e)

    # fallback
    if visual_type == "timeline":
        return {
            "title": "Tenses",
            "type": "timeline",
            "data": ["Past", "Present", "Future"]
        }

    elif visual_type == "comparison":
        return {
            "title": "Voice",
            "type": "comparison",
            "active": "Ram ate a mango",
            "passive": "A mango was eaten by Ram"
        }

    elif visual_type == "visual":
        return {
            "title": "Prepositions",
            "type": "visual",
            "word": "under",
            "example": "The cat is under the table"
        }

    else:
        return {
            "title": "Parts of Speech",
            "type": "category",
            "data": [
                {"name": "Noun", "example": "Dog"},
                {"name": "Verb", "example": "Run"},
                {"name": "Adjective", "example": "Beautiful"}
            ]
        }

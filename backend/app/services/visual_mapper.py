def get_visual_type(topic: str):
    topic = topic.lower()

    if "tense" in topic:
        return "timeline"

    elif "parts of speech" in topic:
        return "category"

    elif "voice" in topic:
        return "comparison"

    elif "preposition" in topic:
        return "visual"

    else:
        return "category"

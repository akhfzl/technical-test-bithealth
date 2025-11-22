from fastapi import FastAPI
from .app import PatientInfo, llm, prompting

app = FastAPI(title="Medical Department Recommender")

@app.post("/recommend")
async def recommend_department(data: PatientInfo):  
    prompt = prompting(data)

    response = llm.invoke(prompt)
    department = response.content.strip()

    return {"recommended_department": department}

from langchain_google_genai import ChatGoogleGenerativeAI
import os
from dotenv import load_dotenv

load_dotenv()

GOOGLE_API_KEY = os.getenv("GOOGLE_API_KEY")

llm = ChatGoogleGenerativeAI(
    model="gemini-2.5-flash",
    google_api_key=GOOGLE_API_KEY,
    temperature=0.2
)

def prompting(data):  
    prompt = f"""
    Kamu adalah asisten triase medis. Tugasmu adalah merekomendasikan departemen rumah sakit
    yang paling sesuai berdasarkan informasi pasien berikut:

    Jenis Kelamin: {data.gender}
    Usia: {data.age}
    Gejala: {", ".join(data.symptoms)}

    Berikan *hanya* nama departemen dalam satu kata atau frasa pendek.
    Contoh: Neurologi, Kardiologi, THT, Pulmonologi, Penyakit Dalam, dll.
    """
    return prompt
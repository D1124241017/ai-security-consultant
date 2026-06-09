# import os

# from langchain_community.document_loaders import DirectoryLoader
# from langchain_text_splitters import RecursiveCharacterTextSplitter

# from langchain_huggingface import HuggingFaceEmbeddings

# from langchain_community.vectorstores import FAISS

# from langchain_groq import ChatGroq

# from langchain.chains.retrieval_qa.base import RetrievalQA
# API KEY
import os
GROQ_API_KEY = os.getenv("GROQ_API_KEY")


# print("正在載入 AI 模型...")


# # 讀取 data 資料夾
# loader = DirectoryLoader("./data", glob="**/*.txt")

# documents = loader.load()


# # 切割文字
# text_splitter = RecursiveCharacterTextSplitter(
#     chunk_size=500,
#     chunk_overlap=50
# )

# texts = text_splitter.split_documents(documents)


# # Embedding
# embeddings = HuggingFaceEmbeddings(
#     model_name="sentence-transformers/all-MiniLM-L6-v2"
# )


# # 建立向量資料庫
# db = FAISS.from_documents(texts, embeddings)


# # LLM
# llm = ChatGroq(
#     model="llama-3.3-70b-versatile"
# )


# # QA Chain
# qa = RetrievalQA.from_chain_type(
#     llm=llm,
#     retriever=db.as_retriever()
# )


# # AI函式
# def ask_ai(question):

#     response = qa.invoke(question)

#     return response["result"]

import os

# from langchain_community.document_loaders import DirectoryLoader

# from langchain_text_splitters import RecursiveCharacterTextSplitter

from langchain_huggingface import HuggingFaceEmbeddings

from langchain_community.vectorstores import FAISS

from langchain_groq import ChatGroq

# from langchain_community.document_loaders import (
#     DirectoryLoader,
#     PyPDFLoader
# )

# API KEY
import os

GROQ_API_KEY = os.getenv("GROQ_API_KEY")

print("正在載入 AI 模型...")

embeddings = HuggingFaceEmbeddings(
    model_name="sentence-transformers/all-MiniLM-L6-v2"
)

db = FAISS.load_local(
    "vector_db",
    embeddings,
    allow_dangerous_deserialization=True
)

# print("正在載入 AI 模型...")


# # 讀取 data 資料夾
# loader = DirectoryLoader(
#     "./data",
#     glob="**/*.pdf",
#     loader_cls=PyPDFLoader
# )

# documents = loader.load()


# # 切割文字
# text_splitter = RecursiveCharacterTextSplitter(
#     chunk_size=500,
#     chunk_overlap=50
# )

# texts = text_splitter.split_documents(documents)


# # Embedding
# embeddings = HuggingFaceEmbeddings(
#     model_name="sentence-transformers/all-MiniLM-L6-v2"
# )


# # 建立向量資料庫
# db = FAISS.from_documents(
#     texts,
#     embeddings
# )


# Groq
llm = ChatGroq(
    model="llama-3.3-70b-versatile"
)


# AI函式
def ask_ai(question):

    docs = db.similarity_search(question, k=3)

    context = "\n".join([doc.page_content for doc in docs])

    prompt = f"""
你是一位專業資安顧問。

以下是文件內容：

{context}

使用者問題：
{question}

請用專業方式回答。
"""

    response = llm.invoke(prompt)

    return response.content


# 測試
if __name__ == "__main__":

    while True:

        q = input("問題：")

        if q == "exit":
            break

        answer = ask_ai(q)

        print("\nAI回答：")
        print(answer)
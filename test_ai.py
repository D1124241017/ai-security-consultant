from ai_engine import ask_ai

while True:

    q = input("問題：")

    if q == "exit":
        break

    answer = ask_ai(q)

    print("\nAI回答：")
    print(answer)
import pandas as pd
data = {"Restaurant":["Biryani House","Pizza Hub","Burger Point","Pizza Hub",
                  "Biryani House","Burger Point","Pizza Hub","Biryani House",
                  "Burger Point","Pizza Hub"],

    "City":["Hyderabad","Bangalore","Chennai","Bangalore",
            "Hyderabad","Chennai","Bangalore","Hyderabad",
            "Chennai","Bangalore"],

    "Order_Value":[450,600,300,700,550,250,650,500,350,750]}
df = pd.DataFrame(data)
print("Total Revenue:", df["Order_Value"].sum())
print("Average Order Value:", df["Order_Value"].mean())
print("\nRevenue By Restaurant")
print(df.groupby("Restaurant")["Order_Value"].sum())
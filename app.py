import streamlit as st
import pandas as pd
import pickle
import os
from sklearn.neighbors import LocalOutlierFactor
import numpy as np

st.title(" Tax Evasion Detection using LOF Model")
st.write("Enter financial details below and check if the record is suspicious or normal.")

# Load your pre-trained model
model_path = "best_model_lof.pkl"

if os.path.exists(model_path):
    try:
        with open(model_path, "rb") as f:
            model = pickle.load(f)
        st.success("✅ LOF Model Loaded Successfully")
    except Exception as e:
        st.error(f"❌ Error loading model: {str(e)}")
        st.stop()
else:
    st.error("❌ Model file 'best_model_lof.pkl' not found. Please ensure it's in the same directory.")
    st.stop()

# Define the exact feature names from  model
feature_names = [
    'id', 'age', 'annual_income', 'reported_income', 'expenses', 
    'bank_deposits', 'num_large_transactions', 'foreign_account', 
    'tax_rate_percent', 'tax_paid', 'audit_flag', 'tax_evasion_flag'
]

# Input section
st.subheader(" Enter Financial Details for Prediction:")

# Create two columns for better layout
col1, col2 = st.columns(2)

user_input = {}

with col1:
    user_input['id'] = st.number_input(
        "ID",
        value=1.0,
        step=1.0
    )
    
    user_input['age'] = st.number_input(
        "Age",
        min_value=18.0,
        max_value=100.0,
        value=35.0,
        step=1.0
    )
    
    user_input['annual_income'] = st.number_input(
        "Annual Income",
        min_value=0.0,
        value=50000.0,
        step=1000.0
    )
    
    user_input['reported_income'] = st.number_input(
        "Reported Income",
        min_value=0.0,
        value=45000.0,
        step=1000.0
    )
    
    user_input['expenses'] = st.number_input(
        "Expenses",
        min_value=0.0,
        value=20000.0,
        step=1000.0
    )
    
    user_input['bank_deposits'] = st.number_input(
        "Bank Deposits",
        min_value=0.0,
        value=15000.0,
        step=1000.0
    )

with col2:
    user_input['num_large_transactions'] = st.number_input(
        "Number of Large Transactions",
        min_value=0.0,
        value=3.0,
        step=1.0
    )
    
    user_input['foreign_account'] = st.selectbox(
        "Foreign Account",
        options=[0.0, 1.0],
        format_func=lambda x: "No" if x == 0.0 else "Yes",
        index=0
    )
    
    user_input['tax_rate_percent'] = st.number_input(
        "Tax Rate (%)",
        min_value=0.0,
        max_value=100.0,
        value=25.0,
        step=1.0
    )
    
    user_input['tax_paid'] = st.number_input(
        "Tax Paid",
        min_value=0.0,
        value=11250.0,
        step=1000.0
    )
    
    user_input['audit_flag'] = st.selectbox(
        "Audit Flag",
        options=[0.0, 1.0],
        format_func=lambda x: "No" if x == 0.0 else "Yes",
        index=0
    )
    
    user_input['tax_evasion_flag'] = st.selectbox(
        "Tax Evasion Flag",
        options=[0.0, 1.0],
        format_func=lambda x: "No" if x == 0.0 else "Yes",
        index=0
    )

# Create input dataframe with correct feature order
input_df = pd.DataFrame([user_input])[feature_names]

# Prediction
if st.button("🔍 Check for Tax Evasion", type="primary"):
    try:
        with st.spinner("Analyzing financial patterns..."):
            prediction = model.predict(input_df)
        
        st.subheader(" Prediction Result:")
        
        if prediction[0] == -1:
            st.error(" **SUSPICIOUS RECORD DETECTED**")
            st.write("**Possible Tax Evasion Indicators Found**")
        else:
            st.success("**NORMAL RECORD**")
            st.write("**No significant tax evasion indicators found**")
        
        # Show what values were entered
        with st.expander("View Entered Values"):
            for feature, value in user_input.items():
                st.write(f"**{feature}:** {value}")
            
    except Exception as e:
        st.error(f"❌ Prediction error: {str(e)}")
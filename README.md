# Harman-Foods-INC.-Harvard-Business-impact-Case-Analysis

Harmon Foods, Inc. is a family-owned food processing company based in the United States. The company has a long history of success in the food industry, specializing in the production of high-quality, value-added food products.

# Problem Statement 

Harman Foods was experiencing significant challenges with forecasting in the sales of Treat, their ready-to-eat breakfast cereal. In accuracy in forecasting the sales for the treat created a big problem that led to costly production changes resulting in lower profitability.
the Company faces a variation of 50% to 200% in comparison with its actual sales. The Company was also facing inventory problems, increase in their cost of production and the profitability of the company become low. Moreover, the advertisement and the marketing cost is also increased as a result of poor forecasting techniques adopted by the company.
To mitigate these issues, the company must develop a robust sales forecasting methodology to accurately predict sales and make informed business decisions.

# Objective 

The Objective of this project is to develop and estimate a forecasting model for Harmon Foods. 
The forecasting model will consider various factors such as time trends, seasonality, consumer packs & dealer allowance. 
Additionally, we will conduct a Dublin-Watson test to check for autocorrelation in the residuals of the model. 
Finally, we will generate a forecast along with prediction intervals to provide insights into future case shipment for Harmon Foods.

# Data Collection

Collecting the dataset from Github in a csv file formats . The dataset includes information on case shipments, month, consumer packs (cp, cp.1, cp.2, cp.3) and other relevant variables such as dealer allowances (da, da.1, da.2, da.3) and seasonal index (si), where cp.1, da.1, da.2 represents the lags of the consumer packs and dealer allowance variables.

# Data Cleaning 

Using Python to convert Null values , Encoding categorical variables, handling missing values, standardize formats and prepare for data analysis.

# Data Loading 

Loading the cleaned, processed CSV into SQLite queries in SQLite Database Software (DBgate) for efficient query and analysis.
Executing SQLite queries to answer specific questions and extracting insights. 

# Data Analysis [Using R]

a) Using Linear Regression models to forecast case shipments over time, identify and trends or seasonality in the data and explore the relationship between case shipments and other variables such as consumer packs and promotions.
b) Build te regression model, starting with the independent variables in the file "Harmon.CSV". Please include the regression output for your model in your report.
c) Argue that your model is good :
- How does it compare with other possible models (if you include / remove some independent variables etc.) ?
- Check whether the regression assumptions are satisfied (briefly summarise your conclusions from residual analysis).

# Interpreting the results

a) Give a short interpretation for each of the regression coefficients in yoor model. Construct 80% confidence intervals for each coefficient.
b) Using Dublin-Watson test to check auto-correlation in the residuals of the model.

# Data Visualization

Performing Data Visualization in R with R package ggplot2 such as Aesthetics layer, Geometric layer, Bar-Plot, Scatter Plot, Histogram Plot, Scales and Coordinate Systems.

# CONCLUSION

This case analysis demonstrates that poor sales forecasting significantly impacted Harmon Foods’ profitability through inventory inefficiencies and increased production and marketing costs. By integrating cleaned data, regression-based forecasting, diagnostic tests, and visualization, the proposed model captures trends, seasonality, and promotional effects effectively. Residual analysis and the Durbin–Watson test support model reliability, enabling data-driven planning, cost control, and improved decision-making for future case shipments.

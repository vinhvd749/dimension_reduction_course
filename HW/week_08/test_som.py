import pandas as pd
import numpy as np

data = pd.read_csv('my_clean_data.csv')
from sklearn_som.som import SOM

dim = 11
kidney_som = SOM(m=5, n=8, dim=dim)
X = data.to_numpy()[:, :dim]
X = X.astype(np.float32)
kidney_som.fit(X)
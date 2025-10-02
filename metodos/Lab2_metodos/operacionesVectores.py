import numpy as np

velocidades = [30, 35, 28, 40, 38, 33]


velocidad_promedio = sum(velocidades) / len(velocidades)

velocidad_maxima = max(velocidades)
velocidad_minima = min(velocidades)

suma_diferencias_cuadrado = sum([(x - velocidad_promedio) ** 2 for x in velocidades])
desviacion_estandar_manual = (suma_diferencias_cuadrado / len(velocidades)) ** 0.5

desviacion_estandar_funcion = np.std(velocidades)

print(f"Vector de velocidades: {velocidades}")
print(f"Velocidad promedio: {velocidad_promedio:.2f}")
print(f"Velocidad máxima: {velocidad_maxima}")
print(f"Velocidad mínima: {velocidad_minima}")
print(f"Desviación estándar (cálculo manual): {desviacion_estandar_manual:.2f}")
print(f"Desviación estándar (con función de numpy): {desviacion_estandar_funcion:.2f}")
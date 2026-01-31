# 🏰 Torre de Hanói em Assembly (x86-64)

Este projeto implementa o algoritmo clássico da **Torre de Hanói** usando **Assembly x86-64 (NASM)**.  
O programa lê a quantidade de discos, valida a entrada e exibe passo a passo todos os movimentos necessários para resolver o problema.

---

## 📌 Funcionalidades

- Entrada do usuário (0 a 9 discos)  
- Tratamento de erro para entrada igual a zero  
- Implementação recursiva usando pilha manual  
- Impressão detalhada dos movimentos  
- Manipulação direta de registradores e syscalls  
- Finalização limpa com mensagem “Concluido!”

---

## 📷 Exemplos de Execução

### ✔️ Execução com 3 discos  
<img width="1518" height="722" alt="Captura de tela 2026-01-31 115330" src="https://github.com/user-attachments/assets/779507ba-1e9d-4372-b1bb-72912af3ed70" />



### ❌ Entrada inválida (0 discos)  
<img width="1505" height="688" alt="Captura de tela 2026-01-31 115352" src="https://github.com/user-attachments/assets/c927055e-ac08-43d6-8c03-cf4c8c32ccc4" />

---

## ▶️ Como Compilar e Executar

```bash
nasm -f elf64 hanoi.asm -o hanoi.o
ld hanoi.o -o hanoi
./hanoi
```

---

## 📂 Estrutura

```
hanoi.asm        # Código fonte principal
README.md        # Documentação
images/          # Prints usados no README
```

---

## 🛠️ Tecnologias

- **NASM (x86-64)**
- **Syscalls Linux**
- **Recursão via pilha**
- **Manipulação direta de registradores**

---

## 🧠 Sobre o algoritmo

A solução segue a lógica clássica:

1. Mover n−1 discos para a torre auxiliar  
2. Mover o disco maior para a torre destino  
3. Mover os n−1 discos da torre auxiliar para a torre destino  

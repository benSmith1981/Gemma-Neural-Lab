# Gemma Neural Lab

A local research dashboard for Ollama `gemma3:1b` on macOS, with agent experiments, transformer activation inspection, attention maps, prompt comparison and 3D vector-space exploration.

## Features
- Researcher, Critic and Synthesiser agent roles using local Ollama chat calls.
- Compare two prompts using Hugging Face Gemma hidden states.
- Layer-by-token hidden-state RMS heatmap and token activation magnitudes.
- Final-layer attention map averaged across attention heads.
- 2D PCA comparison of token hidden states.
- 3D PCA/t-SNE map of whole-text vectors from Ollama `/api/embed`.
- Cosine similarity matrix, vector inspection and CSV export.

## Run on macOS
1. Install Ollama: https://ollama.com/download
2. Pull the model: `ollama pull gemma3:1b`
3. Clone this repository and enter its folder.
4. Run `chmod +x start_mac.sh && ./start_mac.sh`.
5. Open the Streamlit URL shown in Terminal (normally http://localhost:8501).

## Hugging Face access
The neural inspection tabs load `google/gemma-3-1b-it` separately from Ollama. You may need to accept Google's Gemma licence on Hugging Face and set a token:

```bash
export HF_TOKEN=your_huggingface_token
```

## Important scientific distinction
The Vector Space Explorer uses Ollama's `/api/embed` endpoint and obtains one pooled vector per complete text. The Neural Activity and Compare tabs load the Hugging Face checkpoint and capture token-level hidden states and attention. These are different measurements. PCA and t-SNE are lossy projections; proximity in a 2D/3D projection should not be treated as proof of a concept or meaning stored at that coordinate.

The agent roles are sequential prompts to one local model, not separate neural networks. Attention weights alone do not explain model reasoning.

## Model
- Ollama generation model: `gemma3:1b`
- Hugging Face inspection checkpoint: `google/gemma-3-1b-it`

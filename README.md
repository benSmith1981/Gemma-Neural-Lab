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


## Sparse Autoencoder (SAE) Feature Lab

The **🧬 Sparse Autoencoder Lab** tab adds an experimental Top-K sparse autoencoder workflow for the Hugging Face checkpoint `google/gemma-3-1b-it`.

### What it does
1. Captures real token-level residual-stream vectors from a selected transformer layer.
2. Trains an overcomplete Top-K dictionary (default: 2× hidden width) using reconstruction loss and a sparse Top-K code.
3. Displays training loss, reconstruction MSE / explained variance, feature activity, and the tokens that most strongly activate each learned feature.
4. Runs a baseline generation and a temporary SAE decoder-direction intervention, then displays both answers and exports experiment metadata as JSON.

### Interpreting the results
- A feature is a learned direction in the SAE dictionary, not automatically a human-readable concept or a single biological-style neuron.
- High-activation tokens are clues for interpreting a feature, not proof of its meaning.
- Explained variance measures reconstruction quality, not semantic correctness.
- A changed answer shows that an intervention influenced that generation; it does not prove a feature is a clean concept or that the model has permanently changed.
- Validate candidate features with held-out prompts, matched controls, multiple strengths (including negative strengths), and multiple training runs.
- The first implementation uses a compact Top-K SAE for experimentation; it is not a reproduction of Anthropic's production-scale SAE training recipe.

The Mac version selects MPS when available and otherwise CPU. The NVIDIA version uses CUDA when available through the existing model loader.


## Subject obsession experiment (SAE feature steering)

The dashboard now includes a **🎯 Subject obsession experiment** tab. It provides a controlled workflow:

1. Enter a target subject and balanced positive/control prompt examples.
2. Capture real token-level hidden states at a selected layer.
3. Train a Top-K SAE on both groups.
4. Rank SAE features by subject-vs-control activation gap and standardised selectivity.
5. Choose a candidate feature and steer it during generation.
6. Run a multi-prompt test to see whether the model repeatedly introduces the target subject into unrelated answers.

The continuous steering mode applies the selected SAE decoder direction on every forward pass, including generated tokens (the generation path uses full-sequence recomputation with KV caching disabled). This is different from modifying only the original prompt.

### Important checkpoint distinction

The web dashboard's SAE and subject-steering workflow uses the Hugging Face checkpoint selected in the sidebar (default `google/gemma-3-1b-it`). The separate llama.cpp callback experiments use the Ollama Q4_K_M GGUF blob. These are different model representations and runtimes: do not reuse feature IDs or assume the outlier coordinate 1038 is the same feature in both. Train and validate the SAE on the same checkpoint/runtime you intend to steer.

A rise in subject mentions is only a crude proxy for obsession. Inspect answer quality, compare held-out subject and control prompts, and repeat with multiple seeds and layers. Strong steering can degrade coherence or cause repetitive output; start with low strengths. No model weights are permanently changed.

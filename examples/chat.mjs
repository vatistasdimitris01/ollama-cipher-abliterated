import ollama from "ollama";

const model = process.env.OLLAMA_MODEL ?? "vatistasdim/Cipher-Abliterated";
const prompt =
  process.argv.slice(2).join(" ") ||
  "Hello! Brainstorm three useful local AI workflows.";

const response = await ollama.chat({
  model,
  messages: [{ role: "user", content: prompt }],
  options: { temperature: 0.85, num_ctx: 2048 },
});

console.log(response.message.content);


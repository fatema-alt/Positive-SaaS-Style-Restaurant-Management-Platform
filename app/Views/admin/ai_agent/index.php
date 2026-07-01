<?= view('layouts/header') ?>
<?= view('layouts/sidebar') ?>

<main class="main-content">
    <div class="page-header">
        <div>
            <span class="eyebrow">AI Business Assistant</span>
            <h1>AI Agent</h1>
        </div>
    </div>

    <div class="ai-agent-card">
        <div class="ai-agent-intro">
            <h3>Ask your restaurant business question</h3>
            <p>
                Example: Which item should I promote? Why are sales low?
                Which stock should I buy first?
            </p>
        </div>

        <div class="ai-quick-actions">
            <button type="button" data-question="আজকের business performance কেমন?">Today performance</button>
            <button type="button" data-question="Last 30 days sales analyze kore suggestion dao">30 days analysis</button>
            <button type="button" data-question="Which menu items should I promote and why?">Promotion idea</button>
            <button type="button" data-question="Low stock item gula priority wise bolo">Stock priority</button>
            <button type="button" data-question="Profit margin improve korar jonno ki korte pari?">Profit suggestion</button>
        </div>

        <div class="ai-chat-box" id="aiChatBox">
            <div class="ai-message ai-message-bot">
                Hi! I can analyze your restaurant sales, menu, stock and payment data. Ask me anything about your business.
            </div>
        </div>

        <form id="aiForm" class="ai-input-row">
            <input 
                type="text" 
                id="aiQuestion" 
                placeholder="Ask: Which product is best selling?" 
                autocomplete="off"
                required
            >
            <button type="submit">Ask AI</button>
        </form>
    </div>
</main>

<script>
const chatBox = document.getElementById('aiChatBox');
const aiForm = document.getElementById('aiForm');
const aiQuestion = document.getElementById('aiQuestion');

function addMessage(text, type) {
    const div = document.createElement('div');
    div.className = 'ai-message ' + (type === 'user' ? 'ai-message-user' : 'ai-message-bot');
    div.textContent = text;
    chatBox.appendChild(div);
    chatBox.scrollTop = chatBox.scrollHeight;
}

async function askAI(question) {
    addMessage(question, 'user');
    addMessage('Thinking...', 'bot');

    const thinkingMessage = chatBox.lastChild;

    const formData = new FormData();
    formData.append('question', question);

    try {
        const response = await fetch("<?= base_url('admin/ai-agent/ask') ?>", {
            method: 'POST',
            body: formData,
            headers: {
                'X-Requested-With': 'XMLHttpRequest'
            }
        });

        const data = await response.json();

        if (data.success) {
            thinkingMessage.textContent = data.answer;
        } else {
            thinkingMessage.textContent = data.message || 'AI failed to answer.';
        }
    } catch (error) {
        thinkingMessage.textContent = 'Request failed. Check internet/API key/server error.';
    }

    chatBox.scrollTop = chatBox.scrollHeight;
}

aiForm.addEventListener('submit', function(e) {
    e.preventDefault();

    const question = aiQuestion.value.trim();
    if (!question) return;

    aiQuestion.value = '';
    askAI(question);
});

document.querySelectorAll('.ai-quick-actions button').forEach(button => {
    button.addEventListener('click', () => {
        askAI(button.dataset.question);
    });
});
</script>
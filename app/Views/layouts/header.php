<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<?= base_url('assets/css/style.css') ?>">
    <link rel="icon" type="image/png" sizes="40x40" href="<?= base_url('assets/images/pos.png') ?>">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>

<body>

<header class="header">
    <div class="header-left">
        <button class="nav-toggle" id="mobileToggle">☰</button>
        <img src="<?= base_url('assets/images/poswhite.png') ?>" class="logo-icon">
    </div>

    <div class="header-center">
        <img src="<?= base_url('assets/images/poswhite.png') ?>" class="logo-icon-mobile">
    </div>

    <div class="header-right">

       <button type="button" class="header-ai-btn" id="aiFloatBtn">
    <i class="fa-solid fa-wand-magic-sparkles"></i>
    <span>Ask AI</span>
</button>
        <div class="user-menu">
            <button class="user-btn" id="userBtn">
                <span class="avatar">
                    <i class="fa-regular fa-circle-user"></i>
                </span>

                <span class="user-name">
                    <?= esc(session()->get('user_name') ?? 'User') ?>
                </span>

                <span class="arrow">▼</span>
            </button>

            <div class="dropdown" id="dropdownMenu">
                <a href="<?= base_url('admin/profile') ?>">Profile</a>
                <a href="<?= base_url('logout') ?>">Logout</a>
            </div>
        </div>

    </div>
</header>



<div class="ai-panel" id="aiPanel">

    <div class="ai-panel-header">
        <div class="ai-agent-title">
            <span class="ai-agent-icon">🤖</span>

            <div>
                <h3>AI Business Assistant</h3>
                <small>
                    Sales, stock, profit & smart suggestions
                    <span class="ai-online-dot"></span>
                </small>
            </div>
        </div>

        <button type="button" id="aiCloseBtn" class="ai-close-btn">×</button>
    </div>

    <div class="ai-quick-buttons">
        <button type="button" data-question="আজকের sales summary dao">
            Today Sales
        </button>

        <button type="button" data-question="Last 30 days business analysis dao">
            30 Days
        </button>

        <button type="button" data-question="Top selling item gula bolo">
            Top Items
        </button>

        <button type="button" data-question="Low stock item gula priority wise bolo">
            Low Stock
        </button>

        <button type="button" data-question="Profit improve korar tips dao">
            Profit Tips
        </button>
    </div>

    <div class="ai-chat-body" id="aiChatBody">
        <div class="ai-msg ai-bot">
            Welcome! I can analyze your restaurant sales, stock, menu, expenses and profit.

            Try asking:
            • আজকের sales কেমন?
            • Top selling items কী?
            • কোন stock আগে কিনতে হবে?
            • Profit improve করতে কী করা যায়?
        </div>
    </div>

    <form class="ai-chat-form" id="aiChatForm">
        <input 
            type="text" 
            id="aiQuestionInput" 
            placeholder="Ask anything about your business..." 
            autocomplete="off"
            required
        >

        <button type="submit" class="ai-send-btn" title="Send">
            <i class="fa-solid fa-paper-plane"></i>
        </button>
    </form>

    <div class="ai-panel-footer">
        <span>
            <i class="fa-solid fa-circle-info"></i>
            AI suggestions are based on current system data. Verify important decisions.
        </span>

        <button type="button" id="aiClearBtn">
            Clear
        </button>
    </div>

</div>




<div class="sidebar-overlay" id="sidebarOverlay"></div>

<script src="<?= base_url('assets/js/button.js') ?>"></script>

<script>
document.addEventListener('DOMContentLoaded', function () {

    // User dropdown
    const userBtn = document.getElementById('userBtn');
    const dropdownMenu = document.getElementById('dropdownMenu');

    if (userBtn && dropdownMenu) {
        userBtn.addEventListener('click', function () {
            dropdownMenu.classList.toggle('show');
        });
    }

    // Sidebar mobile toggle
    const mobileToggle = document.getElementById('mobileToggle');
    const sidebar = document.querySelector('.sidebar');
    const sidebarOverlay = document.getElementById('sidebarOverlay');

    if (mobileToggle && sidebar && sidebarOverlay) {
        mobileToggle.addEventListener('click', function () {
            sidebar.classList.toggle('open');
            sidebarOverlay.classList.toggle('active');
        });

        sidebarOverlay.addEventListener('click', function () {
            sidebar.classList.remove('open');
            sidebarOverlay.classList.remove('active');
        });
    }

    // AI panel open/close
    const aiFloatBtn = document.getElementById('aiFloatBtn');
    const aiPanel = document.getElementById('aiPanel');
    const aiCloseBtn = document.getElementById('aiCloseBtn');
    const aiChatBody = document.getElementById('aiChatBody');
    const aiChatForm = document.getElementById('aiChatForm');
    const aiQuestionInput = document.getElementById('aiQuestionInput');

    if (aiFloatBtn && aiPanel) {
        aiFloatBtn.addEventListener('click', function () {
            aiPanel.classList.toggle('open');
        });
    }

    if (aiCloseBtn && aiPanel) {
        aiCloseBtn.addEventListener('click', function () {
            aiPanel.classList.remove('open');
        });
    }

    function addAiMessage(text, type) {
        if (!aiChatBody) return null;

        const div = document.createElement('div');
        div.className = 'ai-msg ' + (type === 'user' ? 'ai-user' : 'ai-bot');
        div.textContent = text;

        aiChatBody.appendChild(div);
        aiChatBody.scrollTop = aiChatBody.scrollHeight;

        return div;
    }

    async function askAI(question) {
        addAiMessage(question, 'user');

        const loadingMessage = addAiMessage('Thinking...', 'bot');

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

            if (loadingMessage) {
                if (data.success) {
                    loadingMessage.textContent = data.answer;
                } else {
                    loadingMessage.textContent = data.message || 'AI failed to answer.';
                }
            }

        } catch (error) {
            if (loadingMessage) {
                loadingMessage.textContent = 'Request failed. Please check API key, internet or server error.';
            }
        }

        if (aiChatBody) {
            aiChatBody.scrollTop = aiChatBody.scrollHeight;
        }
    }

    if (aiChatForm && aiQuestionInput) {
        aiChatForm.addEventListener('submit', function (e) {
            e.preventDefault();

            const question = aiQuestionInput.value.trim();

            if (!question) {
                return;
            }

            aiQuestionInput.value = '';
            askAI(question);
        });
    }

    document.querySelectorAll('.ai-quick-buttons button').forEach(function (button) {
        button.addEventListener('click', function () {
            const question = this.dataset.question;

            if (question) {
                askAI(question);
            }
        });
    });

});
const aiClearBtn = document.getElementById('aiClearBtn');

if (aiClearBtn && aiChatBody) {
    aiClearBtn.addEventListener('click', function () {
        aiChatBody.innerHTML = `
            <div class="ai-msg ai-bot ai-welcome-msg">
                <p>Welcome! I can analyze your restaurant sales, stock, menu, expenses and profit.</p>

                <div class="ai-example-box">
                    <strong>Try asking:</strong>
                    <ul>
                        <li>আজকের sales কেমন?</li>
                        <li>Top selling items কী?</li>
                        <li>কোন stock আগে কিনতে হবে?</li>
                        <li>Profit improve করতে কী করা যায়?</li>
                    </ul>
                </div>
            </div>
        `;
    });
}
</script>
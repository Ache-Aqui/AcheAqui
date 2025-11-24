// =========================
// Integração com Banco de Dados - VERSÃO FORÇADA
// =========================

// Carregar produtos do banco
async function carregarProdutosDoBanco() {
    try {
        console.log('🔍 Buscando produtos da API Python...');
        const response = await fetch('http://localhost:5000/api/produtos');
        
        if (!response.ok) {
            throw new Error(`Erro HTTP: ${response.status}`);
        }
        
        const data = await response.json();
        console.log('✅ Resposta da API recebida!');
        
        if (data.success) {
            console.log(`🎉 ${data.data.length} produtos carregados com sucesso!`);
            return data.data;
        } else {
            console.error('❌ Erro na API:', data.error);
            return [];
        }
    } catch (error) {
        console.error('💥 Erro ao carregar produtos:', error);
        return [];
    }
}

// FORÇAR exibição de produtos na página de produtos
function forcarExibicaoProdutos() {
    console.log('🎯 FORÇANDO exibição de produtos...');
    
    // Procura por qualquer container que possa mostrar produtos
    const containers = [
        document.getElementById('produtos-container'),
        document.querySelector('.produtos-container'),
        document.querySelector('main'),
        document.querySelector('.products-grid'),
        document.querySelector('.container')
    ];
    
    let container = containers.find(c => c !== null);
    
    if (!container) {
        // Se não encontrou container, cria um
        container = document.createElement('div');
        container.id = 'produtos-forcado';
        container.style.padding = '20px';
        document.body.prepend(container);
        console.log('📦 Container criado forçadamente');
    }
    
    console.log('🎯 Usando container:', container);
    
    // Carrega e exibe produtos
    carregarProdutosDoBanco().then(produtos => {
        if (produtos.length === 0) {
            container.innerHTML = '<p style="text-align: center; padding: 40px;">Nenhum produto encontrado.</p>';
            return;
        }
        
        console.log(`📦 Exibindo ${produtos.length} produtos FORÇADAMENTE`);
        let html = '<h2 style="text-align: center; margin-bottom: 30px;">🎯 TODOS OS PRODUTOS (Forçado)</h2>';
        
        produtos.forEach(produto => {
            html += `
                <div class="produto-card" style="border: 1px solid #ddd; padding: 20px; margin: 15px; border-radius: 10px; text-align: center; background: white; box-shadow: 0 2px 10px rgba(0,0,0,0.1); display: inline-block; width: 300px; vertical-align: top;">
                    <h3 style="color: #333; margin-bottom: 10px; font-size: 18px;">${produto.nome_produto}</h3>
                    <p style="color: #666; margin: 5px 0; font-size: 14px;"><strong>Categoria:</strong> ${produto.nome_categoria}</p>
                    <p style="color: #555; margin: 5px 0; font-size: 14px; height: 60px; overflow: hidden;">${produto.descricao}</p>
                    <p style="color: #2c5aa0; font-size: 20px; margin: 10px 0; font-weight: bold;">R$ ${produto.preco}</p>
                    <p style="color: #666; margin: 5px 0; font-size: 14px;"><strong>Estoque:</strong> ${produto.estoque} unidades</p>
                    <button onclick="adicionarAoCarrinho(${produto.id_produto}, '${produto.nome_produto.replace(/'/g, "\\'")}', ${produto.preco})" 
                            style="background: #007bff; color: white; padding: 12px 20px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; margin-top: 10px; width: 100%; transition: background 0.3s;"
                            onmouseover="this.style.background='#0056b3'" 
                            onmouseout="this.style.background='#007bff'">
                        🛒 Adicionar ao Carrinho
                    </button>
                </div>
            `;
        });
        
        container.innerHTML = html;
        console.log('✅ Produtos exibidos FORÇADAMENTE!');
    });
}

// Carregar produtos em destaque (primeiros 6) - PARA INDEX.HTML
async function carregarProdutosDestaque() {
    console.log('🏠 Carregando 6 produtos para a página inicial...');
    
    const container = document.getElementById('produtos-container');
    if (!container) {
        console.error('❌ Container #produtos-container não encontrado!');
        return;
    }

    try {
        const produtos = await carregarProdutosDoBanco();
        
        if (produtos.length === 0) {
            container.innerHTML = '<p>Nenhum produto encontrado no banco de dados.</p>';
            return;
        }
        
        console.log(`📦 Exibindo ${Math.min(produtos.length, 6)} produtos em destaque`);
        
        // Pegar apenas os primeiros 6 produtos para destaque
        const produtosDestaque = produtos.slice(0, 6);
        let html = '';
        
        produtosDestaque.forEach(produto => {
            html += `
                <div class="produto-card" style="border: 1px solid #ddd; padding: 20px; margin: 15px; border-radius: 10px; text-align: center; background: white; box-shadow: 0 2px 10px rgba(0,0,0,0.1); display: inline-block; width: 300px; vertical-align: top;">
                    <h3 style="color: #333; margin-bottom: 10px; font-size: 18px;">${produto.nome_produto}</h3>
                    <p style="color: #666; margin: 5px 0; font-size: 14px;"><strong>Categoria:</strong> ${produto.nome_categoria}</p>
                    <p style="color: #555; margin: 5px 0; font-size: 14px; height: 60px; overflow: hidden;">${produto.descricao}</p>
                    <p style="color: #2c5aa0; font-size: 20px; margin: 10px 0; font-weight: bold;">R$ ${produto.preco}</p>
                    <p style="color: #666; margin: 5px 0; font-size: 14px;"><strong>Estoque:</strong> ${produto.estoque} unidades</p>
                    <button onclick="adicionarAoCarrinho(${produto.id_produto}, '${produto.nome_produto.replace(/'/g, "\\'")}', ${produto.preco})" 
                            style="background: #007bff; color: white; padding: 12px 20px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; margin-top: 10px; width: 100%; transition: background 0.3s;"
                            onmouseover="this.style.background='#0056b3'" 
                            onmouseout="this.style.background='#007bff'">
                        🛒 Adicionar ao Carrinho
                    </button>
                </div>
            `;
        });
        
        container.innerHTML = html;
        console.log('✅ Produtos exibidos com sucesso!');
        
    } catch (error) {
        console.error('💥 Erro ao carregar produtos em destaque:', error);
        const container = document.getElementById('produtos-container');
        if (container) {
            container.innerHTML = '<p>Erro ao carregar produtos do banco de dados.</p>';
        }
    }
}

// =========================
// Funções de Cadastro e Login
// =========================

async function cadastrarUsuario(event) {
    if (event) event.preventDefault();
    
    const nome = document.getElementById('nome').value;
    const email = document.getElementById('email').value;
    const senha = document.getElementById('senha').value;
    const telefone = document.getElementById('telefone').value;
    const endereco = document.getElementById('endereco').value;

    console.log('📝 Tentando cadastrar:', { nome, email, telefone });

    try {
        const response = await fetch('http://localhost:5000/api/cadastro', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                nome: nome,
                email: email,
                senha: senha,
                telefone: telefone,
                endereco: endereco
            })
        });

        const resultado = await response.json();
        console.log('📨 Resposta do servidor:', resultado);

        if (resultado.success) {
            alert('✅ Cadastro realizado com sucesso! Faça login para continuar.');
            // Redireciona para login ou limpa o formulário
            if (event) event.target.reset();
            window.location.href = 'login.html';
        } else {
            alert('❌ Erro no cadastro: ' + resultado.error);
        }
    } catch (error) {
        console.error('💥 Erro ao cadastrar:', error);
        alert('❌ Erro de conexão com o servidor');
    }
}

// Função de Login
async function fazerLogin(event) {
    if (event) event.preventDefault();
    
    const email = document.getElementById('email').value;
    const senha = document.getElementById('senha').value;

    console.log('🔐 Tentando login:', email);

    try {
        const response = await fetch('http://localhost:5000/api/login', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                email: email,
                senha: senha
            })
        });

        const resultado = await response.json();
        console.log('📨 Resposta do login:', resultado);

        if (resultado.success) {
            alert('✅ Login realizado com sucesso!');
            // Salva usuário no localStorage
            localStorage.setItem('usuarioLogado', JSON.stringify(resultado.usuario));
            // Redireciona para home
            window.location.href = 'index.html';
        } else {
            alert('❌ Erro no login: ' + resultado.error);
        }
    } catch (error) {
        console.error('💥 Erro no login:', error);
        alert('❌ Erro de conexão com o servidor');
    }
}

// Verificar se usuário está logado
function verificarLogin() {
    const usuario = JSON.parse(localStorage.getItem('usuarioLogado'));
    if (usuario) {
        console.log('👤 Usuário logado:', usuario.nome);
        // Atualizar interface para mostrar usuário logado
        const loginBtn = document.getElementById('login-btn');
        if (loginBtn) {
            loginBtn.innerHTML = `👋 ${usuario.nome} | Sair`;
            loginBtn.onclick = fazerLogout;
        }
    }
    return usuario;
}

// Função de Logout
function fazerLogout() {
    localStorage.removeItem('usuarioLogado');
    alert('👋 Logout realizado com sucesso!');
    window.location.href = 'index.html';
}

// =========================
// Funções do Carrinho
// =========================

function adicionarAoCarrinho(id, nome, preco) {
    console.log('🛒 Adicionando ao carrinho:', nome);
    alert(`✅ "${nome}" adicionado ao carrinho!`);
    
    let carrinho = JSON.parse(localStorage.getItem('carrinho')) || {};
    
    if (carrinho[id]) {
        carrinho[id].quantidade += 1;
    } else {
        carrinho[id] = {
            nome: nome,
            preco: parseFloat(preco),
            quantidade: 1
        };
    }
    
    localStorage.setItem('carrinho', JSON.stringify(carrinho));
}

// =========================
// INICIALIZAÇÃO FORÇADA
// =========================

document.addEventListener('DOMContentLoaded', function() {
    console.log('🚀 Página carregada!');
    console.log('📍 URL:', window.location.href);
    
    // PÁGINA HOME - CARREGA 6 PRODUTOS
    if (document.getElementById('produtos-container')) {
        console.log('🏠 Página HOME detectada - carregando 6 produtos...');
        carregarProdutosDestaque();
    }
    
    // PÁGINA PRODUTOS - FORÇA exibição de TODOS os produtos
    if (window.location.pathname.includes('produtos.html') || window.location.href.includes('produtos')) {
        console.log('📦 Página PRODUTOS detectada - FORÇANDO exibição...');
        setTimeout(forcarExibicaoProdutos, 1000); // Delay para garantir que a página carregou
    }
});

// Forçar execução mesmo se DOMContentLoaded não funcionar
setTimeout(() => {
    console.log('⏰ Execução forçada após timeout...');
    if (window.location.pathname.includes('produtos.html') || window.location.href.includes('produtos')) {
        console.log('📦 Forçando produtos após timeout...');
        forcarExibicaoProdutos();
    }
}, 2000);

// Tornar funções globais
window.carregarProdutosDestaque = carregarProdutosDestaque;
window.forcarExibicaoProdutos = forcarExibicaoProdutos;
window.adicionarAoCarrinho = adicionarAoCarrinho;

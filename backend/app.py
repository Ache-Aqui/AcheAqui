from flask import Flask, jsonify, request
import mysql.connector
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

# Configuração do banco
db_config = {
    'host': 'localhost',
    'user': 'root',
    'password': '',
    'database': 'ecommerce_utilidades'
}

@app.route('/')
def home():
    return jsonify({
        'message': '🚀 API Ecommerce Ache Aqui',
        'version': '1.0',
        'endpoints': {
            'produtos': '/api/produtos',
            'login': '/api/login', 
            'cadastro': '/api/cadastro'
        },
        'status': 'online'
    })


@app.route('/api/produtos')
def get_produtos():
    try:
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor(dictionary=True)
        
        cursor.execute("""
            SELECT p.id_produto, p.nome_produto, p.descricao, p.preco, p.estoque, c.nome_categoria
            FROM produto p 
            INNER JOIN categoria c ON p.id_categoria = c.id_categoria 
            WHERE p.estoque > 0
            ORDER BY c.nome_categoria, p.nome_produto
        """)
        
        produtos = cursor.fetchall()
        cursor.close()
        conn.close()
        
        return jsonify({
            'success': True,
            'data': produtos,
            'total': len(produtos)
        })
        
    except Exception as e:
        return jsonify({
            'success': False,
            'error': str(e)
        }), 500

# Rota de LOGIN - verifica no banco
@app.route('/api/login', methods=['POST'])
def login():
    try:
        dados = request.get_json()
        email = dados.get('email')
        senha = dados.get('senha')
        
        print(f"🔐 Tentativa de login: {email}")
        
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor(dictionary=True)
        
        # Busca usuário pelo email
        cursor.execute("SELECT * FROM cliente WHERE email = %s", (email,))
        usuario = cursor.fetchone()
        
        cursor.close()
        conn.close()
        
        if usuario:
            print(f"✅ Usuário encontrado: {usuario['nome_completo']}")
            # Verifica senha (como está em texto no seu banco)
            if usuario['senha'] == senha:
                return jsonify({
                    'success': True,
                    'usuario': {
                        'id': usuario['id_cliente'],
                        'nome': usuario['nome_completo'],
                        'email': usuario['email'],
                        'telefone': usuario['telefone'],
                        'endereco': usuario['endereco']
                    }
                })
            else:
                print("❌ Senha incorreta")
                return jsonify({'success': False, 'error': 'Senha incorreta'})
        else:
            print("❌ Usuário não encontrado")
            return jsonify({'success': False, 'error': 'E-mail não cadastrado'})
            
    except Exception as e:
        print(f"💥 Erro no login: {str(e)}")
        return jsonify({'success': False, 'error': 'Erro no servidor'})

# Rota de CADASTRO - salva no banco
@app.route('/api/cadastro', methods=['POST'])
def cadastro():
    try:
        dados = request.get_json()
        
        print(f"📝 Tentativa de cadastro: {dados['email']}")
        
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor()
        
        # Verifica se email já existe
        cursor.execute("SELECT id_cliente FROM cliente WHERE email = %s", (dados['email'],))
        if cursor.fetchone():
            print("❌ E-mail já cadastrado")
            return jsonify({'success': False, 'error': 'E-mail já cadastrado'})
        
        # Insere novo usuário no banco
        cursor.execute("""
            INSERT INTO cliente (nome_completo, email, senha, telefone, endereco) 
            VALUES (%s, %s, %s, %s, %s)
        """, (
            dados['nome'], 
            dados['email'], 
            dados['senha'],
            dados.get('telefone', ''), 
            dados.get('endereco', '')
        ))
        
        conn.commit()
        
        # Pega o ID do novo usuário
        novo_id = cursor.lastrowid
        
        # Cria carrinho para o novo usuário
        cursor.execute("INSERT INTO carrinho (id_cliente) VALUES (%s)", (novo_id,))
        conn.commit()
        
        cursor.close()
        conn.close()
        
        print(f"✅ Usuário cadastrado com ID: {novo_id}")
        
        return jsonify({
            'success': True, 
            'message': 'Usuário cadastrado com sucesso',
            'usuario_id': novo_id
        })
        
    except Exception as e:
        print(f"💥 Erro no cadastro: {str(e)}")
        return jsonify({'success': False, 'error': 'Erro ao cadastrar usuário'})

if __name__ == '__main__':
    print("🚀 Servidor Python iniciando...")
    print("📊 API Produtos: http://127.0.0.1:5000/api/produtos")
    print("🔐 API Login: http://127.0.0.1:5000/api/login")
    print("📝 API Cadastro: http://127.0.0.1:5000/api/cadastro")
    app.run(debug=True, port=5000)
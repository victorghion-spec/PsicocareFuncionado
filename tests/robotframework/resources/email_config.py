#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script para enviar relatórios de teste por email
"""

import smtplib
import os
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
from email.mime.base import MIMEBase
from email import encoders
from datetime import datetime

# Configurações de Email
EMAIL_CONFIG = {
    'from_email': 'victor.ghion2@gmail.com',  # Email remetente
    'to_email': 'victor.ghion2@gmail.com',    # Email destinatário
    'smtp_server': 'smtp.gmail.com',          # Servidor SMTP do Gmail
    'smtp_port': 587,                         # Porta SMTP do Gmail
    'subject_prefix': '[PsicoCare] Relatório de Testes',  # Assunto do email
}

def send_test_report(report_path, log_path=None, output_path=None, email_password=None):
    """
    Envia relatório de testes por email
    
    Args:
        report_path: Caminho do arquivo report.html
        log_path: Caminho do arquivo log.html (opcional)
        output_path: Caminho do arquivo output.xml (opcional)
        email_password: Senha do email (se usar autenticação)
    """
    
    try:
        # Verificar se o arquivo de relatório existe
        if not os.path.exists(report_path):
            print(f"❌ Arquivo de relatório não encontrado: {report_path}")
            return False
        
        # Criar mensagem
        msg = MIMEMultipart()
        msg['From'] = EMAIL_CONFIG['from_email']
        msg['To'] = EMAIL_CONFIG['to_email']
        
        # Data e hora atual
        now = datetime.now().strftime("%d/%m/%Y %H:%M:%S")
        
        # Assunto
        msg['Subject'] = f"{EMAIL_CONFIG['subject_prefix']} - {now}"
        
        # Corpo do email
        body = f"""
        <html>
        <body>
            <h2>📊 Relatório de Testes Automatizados - PsicoCare</h2>
            <p>Data e Hora: <strong>{now}</strong></p>
            <p>Os relatórios de teste estão anexados a este email.</p>
            <hr>
            <p><strong>Arquivos anexados:</strong></p>
            <ul>
                <li>📄 report.html - Relatório HTML completo</li>
        """
        
        if log_path and os.path.exists(log_path):
            body += "<li>📋 log.html - Log detalhado</li>"
        
        if output_path and os.path.exists(output_path):
            body += "<li>📦 output.xml - Dados XML dos testes</li>"
        
        body += """
            </ul>
            <hr>
            <p><small>Este é um email automático gerado pelo sistema de testes Robot Framework.</small></p>
        </body>
        </html>
        """
        
        msg.attach(MIMEText(body, 'html', 'utf-8'))
        
        # Anexar report.html
        with open(report_path, 'rb') as attachment:
            part = MIMEBase('application', 'octet-stream')
            part.set_payload(attachment.read())
            encoders.encode_base64(part)
            part.add_header(
                'Content-Disposition',
                f'attachment; filename= {os.path.basename(report_path)}'
            )
            msg.attach(part)
        
        # Anexar log.html se existir
        if log_path and os.path.exists(log_path):
            with open(log_path, 'rb') as attachment:
                part = MIMEBase('application', 'octet-stream')
                part.set_payload(attachment.read())
                encoders.encode_base64(part)
                part.add_header(
                    'Content-Disposition',
                    f'attachment; filename= {os.path.basename(log_path)}'
                )
                msg.attach(part)
        
        # Anexar output.xml se existir
        if output_path and os.path.exists(output_path):
            with open(output_path, 'rb') as attachment:
                part = MIMEBase('application', 'octet-stream')
                part.set_payload(attachment.read())
                encoders.encode_base64(part)
                part.add_header(
                    'Content-Disposition',
                    f'attachment; filename= {os.path.basename(output_path)}'
                )
                msg.attach(part)
        
        # Enviar email
        print(f"📧 Enviando email para {EMAIL_CONFIG['to_email']}...")
        
        # Usar Gmail App Password se disponível
        if email_password:
            server = smtplib.SMTP(EMAIL_CONFIG['smtp_server'], EMAIL_CONFIG['smtp_port'])
            server.starttls()
            server.login(EMAIL_CONFIG['from_email'], email_password)
            text = msg.as_string()
            server.sendmail(EMAIL_CONFIG['from_email'], EMAIL_CONFIG['to_email'], text)
            server.quit()
            print(f"✅ Email enviado com sucesso!")
            return True
        else:
            print("⚠️ Senha do email não fornecida. Email não enviado.")
            print("💡 Dica: Configure uma App Password do Gmail e use como parâmetro.")
            return False
            
    except Exception as e:
        print(f"❌ Erro ao enviar email: {str(e)}")
        return False


if __name__ == "__main__":
    import sys
    
    # Caminhos padrão
    base_path = os.path.join(os.path.dirname(__file__), '../../test-results/robotframework')
    report_path = os.path.join(base_path, 'report.html')
    log_path = os.path.join(base_path, 'log.html')
    output_path = os.path.join(base_path, 'output.xml')
    
    # Verificar argumentos
    if len(sys.argv) > 1:
        report_path = sys.argv[1]
    if len(sys.argv) > 2:
        log_path = sys.argv[2]
    if len(sys.argv) > 3:
        output_path = sys.argv[3]
    if len(sys.argv) > 4:
        email_password = sys.argv[4]
    else:
        # Tentar pegar da variável de ambiente
        email_password = os.environ.get('EMAIL_PASSWORD')
    
    send_test_report(report_path, log_path, output_path, email_password)


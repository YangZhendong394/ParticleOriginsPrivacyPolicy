<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Privacy Policy · Particle Origins</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background: #0a0a1a;
            color: #e8e8f0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 24px 20px 60px;
        }

        .container {
            max-width: 860px;
            width: 100%;
        }

        /* Header */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 32px;
            padding-bottom: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.06);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .brand-icon {
            width: 44px;
            height: 44px;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            box-shadow: 0 6px 20px rgba(33, 147, 176, 0.25);
        }

        .brand-text h1 {
            font-size: 20px;
            font-weight: 700;
            letter-spacing: 0.3px;
            color: #ffffff;
        }

        .brand-text .sub {
            font-size: 12px;
            color: rgba(255, 255, 255, 0.35);
            font-weight: 400;
        }

        .lang-selector select {
            background: rgba(255, 255, 255, 0.06);
            color: rgba(255, 255, 255, 0.85);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 30px;
            padding: 8px 36px 8px 16px;
            font-size: 13px;
            font-weight: 500;
            appearance: none;
            -webkit-appearance: none;
            cursor: pointer;
            outline: none;
            transition: border 0.2s;
            font-family: inherit;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='rgba(255,255,255,0.5)' stroke-width='1.5' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 14px center;
            background-size: 12px 8px;
        }

        .lang-selector select:hover {
            border-color: rgba(109, 213, 237, 0.4);
        }

        .lang-selector select option {
            background: #1a1a2e;
            color: #fff;
        }

        /* Title */
        .page-title {
            margin: 8px 0 6px;
        }

        .page-title h2 {
            font-size: 28px;
            font-weight: 700;
            background: linear-gradient(135deg, #6dd5ed, #a8edea);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-title .effective-date {
            font-size: 14px;
            color: rgba(255, 255, 255, 0.35);
            margin-top: 4px;
            font-weight: 400;
        }

        /* Content */
        .content {
            margin-top: 28px;
        }

        .content p {
            font-size: 15px;
            line-height: 1.8;
            color: rgba(255, 255, 255, 0.75);
            margin-bottom: 16px;
        }

        .content .intro {
            font-size: 15px;
            line-height: 1.8;
            color: rgba(255, 255, 255, 0.85);
            margin-bottom: 24px;
            padding: 16px 20px;
            background: rgba(255, 255, 255, 0.03);
            border-radius: 12px;
            border-left: 3px solid rgba(109, 213, 237, 0.3);
        }

        .section {
            margin-bottom: 28px;
        }

        .section h3 {
            font-size: 17px;
            font-weight: 600;
            color: #ffffff;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section h3 .num {
            color: rgba(109, 213, 237, 0.5);
            font-weight: 400;
            font-size: 14px;
        }

        .section ul {
            list-style: none;
            padding-left: 8px;
            margin: 8px 0 4px;
        }

        .section ul li {
            font-size: 15px;
            line-height: 1.8;
            color: rgba(255, 255, 255, 0.7);
            padding: 2px 0 2px 20px;
            position: relative;
        }

        .section ul li::before {
            content: "•";
            position: absolute;
            left: 0;
            color: rgba(109, 213, 237, 0.5);
            font-weight: 600;
        }

        .section .highlight {
            color: #6dd5ed;
            font-weight: 500;
        }

        .contact-box {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 14px;
            padding: 16px 20px;
            border: 1px solid rgba(255, 255, 255, 0.06);
            margin-top: 8px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
        }

        .contact-box .label {
            color: rgba(255, 255, 255, 0.4);
            font-size: 13px;
        }

        .contact-box .email {
            color: #6dd5ed;
            font-size: 15px;
            font-weight: 500;
            word-break: break-all;
        }

        .footer-note {
            margin-top: 32px;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.05);
            text-align: center;
            font-size: 13px;
            color: rgba(255, 255, 255, 0.2);
        }

        .footer-note a {
            color: rgba(109, 213, 237, 0.5);
            text-decoration: none;
        }
        .footer-note a:hover {
            color: #6dd5ed;
        }

        @media (max-width: 600px) {
            .header {
                flex-direction: column;
                align-items: stretch;
            }
            .lang-selector select {
                width: 100%;
            }
            .page-title h2 {
                font-size: 22px;
            }
            .content p,
            .section ul li,
            .section .intro {
                font-size: 14px;
            }
            .contact-box {
                flex-direction: column;
                align-items: stretch;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <div class="container" id="app">
        <!-- Header -->
        <header class="header">
            <div class="brand">
                <div class="brand-icon">✦</div>
                <div class="brand-text">
                    <h1 id="appName">Particle Origins</h1>
                    <div class="sub" id="appSub">Evolution Simulator</div>
                </div>
            </div>
            <div class="lang-selector">
                <select id="langSelect" onchange="switchLanguage(this.value)">
                    <option value="en">English</option>
                    <option value="zh">中文</option>
                    <option value="ja">日本語</option>
                    <option value="ko">한국어</option>
                    <option value="es">Español (LA)</option>
                    <option value="pt">Português (BR)</option>
                </select>
            </div>
        </header>

        <!-- Title -->
        <div class="page-title">
            <h2 id="policyTitle">Privacy Policy</h2>
            <div class="effective-date" id="effectiveDate">Effective: June 30, 2026</div>
        </div>

        <!-- Content -->
        <div class="content" id="content">
            <!-- All content will be rendered by JavaScript -->
        </div>

        <!-- Footer -->
        <div class="footer-note">
            <p id="footerText">© 2026 Particle Origins. All rights reserved.</p>
        </div>
    </div>

    <script>
        // ---------- 多语言数据 ----------
        const translations = {
            en: {
                appName: 'Particle Origins',
                appSub: 'Evolution Simulator',
                policyTitle: 'Privacy Policy',
                effectiveDate: 'Effective: June 30, 2026',
                intro: 'This app (hereinafter referred to as "this game") respects and protects the privacy rights of all users.',
                sections: [{
                    title: 'I. Information Collection',
                    content: 'This game is a purely offline single-player app. It does NOT collect, store, or transmit your personal information in any way, including but not limited to:',
                    list: [
                        'Personal identification information such as name, email address, phone number',
                        'Location information',
                        'Device identifiers',
                        'Device content such as contacts, photos, files',
                        'Usage logs or behavioral data'
                    ]
                }, {
                    title: 'II. Network Permissions',
                    content: 'This game does NOT request any network permissions. All data is processed locally on your device. No data is uploaded or synced to the cloud.'
                }, {
                    title: 'III. In-App Purchases',
                    content: 'This game includes In-App Purchases (IAP) for unlocking additional content. All payment transactions are processed by the official App Store payment system. This game does NOT access or store any of your payment information.'
                }, {
                    title: 'IV. Third-Party Services',
                    content: 'This game does NOT integrate any third-party SDKs, analytics tools, or advertising services.'
                }, {
                    title: 'V. Children\'s Privacy',
                    content: 'This game does NOT collect personal information from users of any age and is suitable for players of all ages.'
                }, {
                    title: 'VI. Changes to This Privacy Policy',
                    content: 'Any changes to this privacy policy will be displayed within the game. The last update date is shown above.'
                }, {
                    title: 'VII. Contact Us',
                    content: 'If you have any questions about this privacy policy, please contact us at:',
                    contact: 'Email: 598129256@qq.com'
                }],
                footerText: '© 2026 Particle Origins. All rights reserved.'
            },
            zh: {
                appName: '微元溯生',
                appSub: '粒子种群演化模拟器',
                policyTitle: '隐私政策',
                effectiveDate: '更新日期：2026年6月30日',
                intro: '本应用（以下简称「本游戏」）尊重并保护所有用户的隐私权益。',
                sections: [{
                    title: '一、信息收集',
                    content: '本游戏为纯单机游戏，不会以任何方式收集、存储或传输您的个人信息，包括但不限于：',
                    list: [
                        '姓名、邮箱、电话号码等个人身份信息',
                        '位置信息',
                        '设备标识符',
                        '通讯录、相册、文件等设备内容',
                        '使用日志或行为数据'
                    ]
                }, {
                    title: '二、网络权限',
                    content: '本游戏不申请任何网络权限，所有数据均仅在本地设备上处理，无任何数据上传或云端同步行为。'
                }, {
                    title: '三、应用内购买',
                    content: '本游戏包含应用内购买（IAP）功能，用于解锁额外内容。所有支付交易由 App Store 官方支付系统处理，本游戏不接触、不存储您的任何支付信息。'
                }, {
                    title: '四、第三方服务',
                    content: '本游戏不集成任何第三方 SDK、统计分析工具或广告服务。'
                }, {
                    title: '五、儿童隐私',
                    content: '本游戏不会收集任何年龄用户的个人信息，适用于所有年龄段玩家。'
                }, {
                    title: '六、隐私政策变更',
                    content: '如本隐私政策发生变更，更新内容将在游戏内展示。本政策最后更新日期为上方所示日期。'
                }, {
                    title: '七、联系我们',
                    content: '如您对本隐私政策有任何疑问，可通过以下方式联系我们：',
                    contact: '邮箱：598129256@qq.com'
                }],
                footerText: '© 2026 微元溯生。保留所有权利。'
            },
            ja: {
                appName: '微元溯生',
                appSub: 'パーティクル進化シミュレーター',
                policyTitle: 'プライバシーポリシー',
                effectiveDate: '更新日：2026年6月30日',
                intro: '本アプリ（以下「本ゲーム」といいます）は、すべてのユーザーのプライバシー権利を尊重し保護します。',
                sections: [{
                    title: '一、情報収集',
                    content: '本ゲームは完全なオフラインシングルプレイアプリです。個人情報をいかなる方法でも収集、保存、送信しません。これには以下が含まれますが、これらに限定されません：',
                    list: [
                        '氏名、メールアドレス、電話番号などの個人識別情報',
                        '位置情報',
                        'デバイス識別子',
                        '連絡先、写真、ファイルなどのデバイスコンテンツ',
                        '使用ログや行動データ'
                    ]
                }, {
                    title: '二、ネットワーク権限',
                    content: '本ゲームはネットワーク権限を一切要求しません。すべてのデータはローカルデバイス上でのみ処理され、データのアップロードやクラウド同期は行われません。'
                }, {
                    title: '三、アプリ内課金',
                    content: '本ゲームには追加コンテンツをアンロックするためのアプリ内課金（IAP）機能が含まれています。すべての決済取引は App Store 公式決済システムによって処理され、本ゲームはお客様の決済情報にアクセスしたり保存したりしません。'
                }, {
                    title: '四、サードパーティサービス',
                    content: '本ゲームは、いかなるサードパーティSDK、分析ツール、広告サービスも統合していません。'
                }, {
                    title: '五、子供のプライバシー',
                    content: '本ゲームはあらゆる年齢のユーザーの個人情報を収集せず、全年齢のプレイヤーに適しています。'
                }, {
                    title: '六、プライバシーポリシーの変更',
                    content: '本プライバシーポリシーに変更があった場合、更新内容はゲーム内で表示されます。最終更新日は上記の通りです。'
                }, {
                    title: '七、お問い合わせ',
                    content: '本プライバシーポリシーに関するご質問は、以下までお問い合わせください：',
                    contact: 'メール：598129256@qq.com'
                }],
                footerText: '© 2026 微元溯生。All rights reserved.'
            },
            ko: {
                appName: '미원소생',
                appSub: '입자 진화 시뮬레이터',
                policyTitle: '개인정보처리방침',
                effectiveDate: '업데이트 날짜: 2026년 6월 30일',
                intro: '본 앱(이하 "본 게임"이라 함)은 모든 사용자의 개인정보 권리를 존중하고 보호합니다.',
                sections: [{
                    title: '1. 정보 수집',
                    content: '본 게임은 순수 오프라인 싱글 플레이 앱으로, 다음과 같은 개인정보를 어떠한 방식으로도 수집, 저장 또는 전송하지 않습니다:',
                    list: [
                        '이름, 이메일, 전화번호 등 개인 식별 정보',
                        '위치 정보',
                        '기기 식별자',
                        '연락처, 사진, 파일 등 기기 콘텐츠',
                        '사용 로그 또는 행동 데이터'
                    ]
                }, {
                    title: '2. 네트워크 권한',
                    content: '본 게임은 어떠한 네트워크 권한도 요청하지 않습니다. 모든 데이터는 로컬 기기에서만 처리되며, 데이터 업로드나 클라우드 동기화는 없습니다.'
                }, {
                    title: '3. 앱 내 구매',
                    content: '본 게임에는 추가 콘텐츠 잠금 해제를 위한 앱 내 구매(IAP) 기능이 포함되어 있습니다. 모든 결제 거래는 App Store 공식 결제 시스템에서 처리되며, 본 게임은 귀하의 결제 정보에 접근하거나 저장하지 않습니다.'
                }, {
                    title: '4. 제3자 서비스',
                    content: '본 게임은 어떤 제3자 SDK, 분석 도구 또는 광고 서비스도 통합하지 않습니다.'
                }, {
                    title: '5. 아동 개인정보',
                    content: '본 게임은 모든 연령대 사용자의 개인정보를 수집하지 않으며, 모든 연령대의 플레이어에게 적합합니다.'
                }, {
                    title: '6. 개인정보처리방침 변경',
                    content: '본 개인정보처리방침이 변경될 경우, 업데이트 내용은 게임 내에 표시됩니다. 최종 업데이트 날짜는 위에 표시된 날짜입니다.'
                }, {
                    title: '7. 문의하기',
                    content: '본 개인정보처리방침에 대해 문의사항이 있으시면 다음으로 연락해 주세요:',
                    contact: '이메일: 598129256@qq.com'
                }],
                footerText: '© 2026 미원소생. All rights reserved.'
            },
            es: {
                appName: 'Orígenes de Partículas',
                appSub: 'Simulador de Evolución',
                policyTitle: 'Política de Privacidad',
                effectiveDate: 'Última actualización: 30 de junio de 2026',
                intro: 'Esta aplicación (en adelante "este juego") respeta y protege los derechos de privacidad de todos los usuarios.',
                sections: [{
                    title: 'I. Recopilación de Información',
                    content: 'Este juego es una aplicación offline para un jugador. NO recopila, almacena ni transmite su información personal de ninguna manera, incluyendo pero no limitado a:',
                    list: [
                        'Información de identificación personal como nombre, correo electrónico, número de teléfono',
                        'Información de ubicación',
                        'Identificadores de dispositivo',
                        'Contenido del dispositivo como contactos, fotos, archivos',
                        'Registros de uso o datos de comportamiento'
                    ]
                }, {
                    title: 'II. Permisos de Red',
                    content: 'Este juego NO solicita ningún permiso de red. Todos los datos se procesan localmente en su dispositivo. No se carga ni sincroniza ningún dato con la nube.'
                }, {
                    title: 'III. Compras dentro de la Aplicación',
                    content: 'Este juego incluye compras dentro de la aplicación (IAP) para desbloquear contenido adicional. Todas las transacciones de pago son procesadas por el sistema de pago oficial de App Store. Este juego NO accede ni almacena su información de pago.'
                }, {
                    title: 'IV. Servicios de Terceros',
                    content: 'Este juego NO integra ningún SDK de terceros, herramientas de análisis o servicios publicitarios.'
                }, {
                    title: 'V. Privacidad Infantil',
                    content: 'Este juego NO recopila información personal de usuarios de ninguna edad y es adecuado para jugadores de todas las edades.'
                }, {
                    title: 'VI. Cambios a esta Política de Privacidad',
                    content: 'Cualquier cambio a esta política de privacidad se mostrará dentro del juego. La fecha de la última actualización se muestra arriba.'
                }, {
                    title: 'VII. Contáctenos',
                    content: 'Si tiene alguna pregunta sobre esta política de privacidad, puede contactarnos en:',
                    contact: 'Correo electrónico: 598129256@qq.com'
                }],
                footerText: '© 2026 Orígenes de Partículas. Todos los derechos reservados.'
            },
            pt: {
                appName: 'Origens das Partículas',
                appSub: 'Simulador de Evolução',
                policyTitle: 'Política de Privacidade',
                effectiveDate: 'Última atualização: 30 de junho de 2026',
                intro: 'Este aplicativo (doravante "este jogo") respeita e protege os direitos de privacidade de todos os usuários.',
                sections: [{
                    title: 'I. Coleta de Informações',
                    content: 'Este jogo é um aplicativo offline para um jogador. NÃO coleta, armazena ou transmite suas informações pessoais de nenhuma forma, incluindo mas não se limitando a:',
                    list: [
                        'Informações de identificação pessoal como nome, e-mail, número de telefone',
                        'Informações de localização',
                        'Identificadores de dispositivo',
                        'Conteúdo do dispositivo como contatos, fotos, arquivos',
                        'Registros de uso ou dados comportamentais'
                    ]
                }, {
                    title: 'II. Permissões de Rede',
                    content: 'Este jogo NÃO solicita nenhuma permissão de rede. Todos os dados são processados localmente no seu dispositivo. Nenhum dado é carregado ou sincronizado com a nuvem.'
                }, {
                    title: 'III. Compras no Aplicativo',
                    content: 'Este jogo inclui compras no aplicativo (IAP) para desbloquear conteúdo adicional. Todas as transações de pagamento são processadas pelo sistema de pagamento oficial da App Store. Este jogo NÃO acessa nem armazena suas informações de pagamento.'
                }, {
                    title: 'IV. Serviços de Terceiros',
                    content: 'Este jogo NÃO integra nenhum SDK de terceiros, ferramentas de análise ou serviços de anúncios.'
                }, {
                    title: 'V. Privacidade Infantil',
                    content: 'Este jogo NÃO coleta informações pessoais de usuários de nenhuma idade e é adequado para jogadores de todas as idades.'
                }, {
                    title: 'VI. Alterações a esta Política de Privacidade',
                    content: 'Quaisquer alterações a esta política de privacidade serão exibidas dentro do jogo. A data da última atualização está indicada acima.'
                }, {
                    title: 'VII. Fale Conosco',
                    content: 'Se você tiver alguma dúvida sobre esta política de privacidade, entre em contato conosco através de:',
                    contact: 'E-mail: 598129256@qq.com'
                }],
                footerText: '© 2026 Origens das Partículas. Todos os direitos reservados.'
            }
        };

        // ---------- 渲染函数 ----------
        function renderContent(lang) {
            const t = translations[lang];
            if (!t) return;

            // 更新头部
            document.getElementById('appName').textContent = t.appName;
            document.getElementById('appSub').textContent = t.appSub;

            // 更新标题
            document.getElementById('policyTitle').textContent = t.policyTitle;
            document.getElementById('effectiveDate').textContent = t.effectiveDate;

            // 更新页脚
            document.getElementById('footerText').textContent = t.footerText;

            // 更新内容
            const container = document.getElementById('content');
            let html = `<div class="intro">${t.intro}</div>`;

            t.sections.forEach((sec, index) => {
                html += `<div class="section">`;
                html += `<h3><span class="num">${index + 1}.</span> ${sec.title}</h3>`;
                html += `<p>${sec.content}</p>`;

                if (sec.list && sec.list.length > 0) {
                    html += `<ul>`;
                    sec.list.forEach(item => {
                        html += `<li>${item}</li>`;
                    });
                    html += `</ul>`;
                }

                if (sec.contact) {
                    html += `
                        <div class="contact-box">
                            <span class="label">📧</span>
                            <span class="email">${sec.contact}</span>
                        </div>
                    `;
                }

                html += `</div>`;
            });

            container.innerHTML = html;

            // 更新下拉框
            document.getElementById('langSelect').value = lang;
            document.documentElement.lang = lang;
        }

        // ---------- 切换函数 ----------
        function switchLanguage(lang) {
            renderContent(lang);
        }

        // ---------- 默认加载英文 ----------
        document.addEventListener('DOMContentLoaded', function() {
            renderContent('en');
        });
    </script>
</body>
</html>

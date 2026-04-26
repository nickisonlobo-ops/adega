<template>
  <div class="min-h-screen relative overflow-hidden font-sans antialiased" style="background: #0d0407; color: #f5e6d3">

    <!-- Blobs de fundo -->
    <div class="absolute inset-0 pointer-events-none overflow-hidden">
      <div class="absolute -top-32 -left-32 w-[600px] h-[600px] rounded-full opacity-20 blur-[120px]" style="background: radial-gradient(circle, #7d1535, transparent 70%)"></div>
      <div class="absolute -bottom-40 -right-40 w-[700px] h-[700px] rounded-full opacity-15 blur-[130px]" style="background: radial-gradient(circle, #5c0f1e, transparent 70%)"></div>
      <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[500px] h-[500px] rounded-full opacity-10 blur-[90px]" style="background: radial-gradient(circle, #c9a84c, transparent 70%)"></div>
      <!-- Partículas flutuantes -->
      <div class="particle" style="top:8%;right:12%;width:10px;height:10px;background:#7d1535;animation-duration:4s"></div>
      <div class="particle" style="top:18%;right:30%;width:7px;height:7px;background:#c9a84c;animation-duration:5s;animation-delay:.7s"></div>
      <div class="particle" style="top:55%;left:8%;width:9px;height:9px;background:#9b2335;animation-duration:4.5s;animation-delay:1.3s"></div>
      <div class="particle" style="bottom:20%;left:22%;width:6px;height:6px;background:#c9a84c;animation-duration:3.5s;animation-delay:.4s"></div>
      <div class="particle" style="bottom:35%;right:18%;width:8px;height:8px;background:#7d1535;animation-duration:4.2s;animation-delay:1s"></div>
      <div class="particle" style="top:40%;left:40%;width:5px;height:5px;background:#f5e6d3;animation-duration:6s;animation-delay:.2s;opacity:.15"></div>
    </div>

    <!-- ═══════════════ INTRO HERO ═══════════════ -->
    <Transition name="intro">
      <div v-if="showIntro" class="relative z-10 flex flex-col items-center justify-center min-h-screen px-6 py-16 text-center">

        <!-- Badge -->
        <div class="inline-flex items-center gap-2 px-5 py-2 rounded-full border mb-8 shadow-sm intro-badge" style="background:rgba(125,21,53,0.25);border-color:rgba(201,168,76,0.3)">
          <svg class="w-3.5 h-3.5 shrink-0" style="color:#c9a84c" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M9.75 3.104v5.714a2.25 2.25 0 01-.659 1.591L5 14.5M9.75 3.104c-.251.023-.501.05-.75.082m.75-.082a24.301 24.301 0 014.5 0m0 0v5.714c0 .597.237 1.17.659 1.591L19.8 15.3M14.25 3.104c.251.023.501.05.75.082M19.8 15.3l-1.57.393A9.065 9.065 0 0112 15a9.065 9.065 0 00-6.23-.693L5 14.5m14.8.8l1.402 1.402c1 1 .03 2.68-1.28 2.68H4.08c-1.31 0-2.28-1.68-1.28-2.68L4.2 15.3"/>
          </svg>
          <span class="text-xs font-bold tracking-wider uppercase" style="color:#c9a84c">Sistema para Adegas</span>
        </div>

        <!-- Ícone central -->
        <div class="w-20 h-20 rounded-3xl flex items-center justify-center shadow-xl mb-8 intro-icon" style="background:linear-gradient(135deg,#7d1535,#4a0e1f);box-shadow:0 16px 40px rgba(125,21,53,0.5)">
          <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M9.75 3.104v5.714a2.25 2.25 0 01-.659 1.591L5 14.5M9.75 3.104c-.251.023-.501.05-.75.082m.75-.082a24.301 24.301 0 014.5 0m0 0v5.714c0 .597.237 1.17.659 1.591L19.8 15.3M14.25 3.104c.251.023.501.05.75.082M19.8 15.3l-1.57.393A9.065 9.065 0 0112 15a9.065 9.065 0 00-6.23-.693L5 14.5m14.8.8l1.402 1.402c1 1 .03 2.68-1.28 2.68H4.08c-1.31 0-2.28-1.68-1.28-2.68L4.2 15.3"/>
          </svg>
        </div>

        <!-- Headline -->
        <h1 class="font-black tracking-tight mb-5 intro-headline" style="line-height:1.08">
          <span class="block" style="font-size:clamp(2rem,5.5vw,3.8rem);background:linear-gradient(135deg,#f5e6d3,#c9a84c);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text">
            Gerencie sua adega
          </span>
          <span class="block mt-1" style="font-size:clamp(2rem,5.5vw,3.8rem);background:linear-gradient(135deg,#c9a84c,#e8c97a,#f5e6d3);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text">
            com total controle.
          </span>
        </h1>

        <!-- Subheadline -->
        <p class="text-base sm:text-lg max-w-xl mx-auto mb-8 leading-relaxed intro-sub" style="color:rgba(245,230,211,0.6)">
          Estoque de vinhos, vendas, clientes e financeiro — tudo em um só sistema feito para adegas e distribuidoras.
        </p>

        <!-- Benefícios em pills -->
        <div class="flex flex-wrap items-center justify-center gap-3 mb-10 intro-pills">
          <div v-for="b in benefits" :key="b.text" class="flex items-center gap-2 px-4 py-2 rounded-full border text-sm font-semibold" style="background:rgba(255,255,255,0.04);border-color:rgba(201,168,76,0.2);color:#f5e6d3">
            <span class="text-base">{{ b.emoji }}</span>
            <span>{{ b.text }}</span>
          </div>
        </div>

        <!-- CTAs -->
        <div class="flex flex-col sm:flex-row items-center justify-center gap-4 mb-12 intro-ctas">
          <button
            class="inline-flex items-center gap-2 text-base font-black px-10 py-4 rounded-full transition-all duration-200 hover:scale-105 active:scale-100 shadow-xl"
            style="background:linear-gradient(135deg,#9b2335,#7d1535);box-shadow:0 8px 28px rgba(125,21,53,0.5);color:#f5e6d3"
            @click="goTo('register')"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/></svg>
            Criar minha conta grátis
          </button>
          <button
            class="inline-flex items-center gap-2 text-base font-semibold px-8 py-4 rounded-full border-2 transition-all duration-200 shadow-sm hover:scale-105"
            style="border-color:rgba(201,168,76,0.4);color:#c9a84c;background:rgba(201,168,76,0.06)"
            @click="goTo('login')"
          >
            Já tenho uma conta
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M13.5 4.5L21 12m0 0l-7.5 7.5M21 12H3"/></svg>
          </button>
        </div>

        <!-- Social proof -->
        <div class="flex flex-wrap items-center justify-center gap-5 text-sm intro-proof" style="color:rgba(245,230,211,0.4)">
          <div class="flex items-center gap-2">
            <div class="flex -space-x-2">
              <div v-for="(c, i) in avatarColors" :key="i" class="w-8 h-8 rounded-full border-2 flex items-center justify-center text-xs font-black" style="border-color:#0d0407;color:#f5e6d3" :style="{ background: c }">{{ avatarInitials[i] }}</div>
            </div>
            <span class="font-semibold">+200 adegas ativas</span>
          </div>
          <span style="color:rgba(201,168,76,0.3)" class="hidden sm:inline">&bull;</span>
          <div class="flex items-center gap-1.5">
            <svg class="w-4 h-4" style="color:#c9a84c" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
            <span>Sem cartão de crédito</span>
          </div>
          <span style="color:rgba(201,168,76,0.3)" class="hidden sm:inline">&bull;</span>
          <div class="flex items-center gap-1.5">
            <svg class="w-4 h-4" style="color:#c9a84c" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
            <span>Dados seguros</span>
          </div>
        </div>

      </div>
    </Transition>

    <!-- ═══════════════ FORMULÁRIO ═══════════════ -->
    <Transition name="form">
      <div v-if="!showIntro" class="relative z-10 flex flex-col items-center justify-center min-h-screen px-4 py-12">

        <!-- Botão voltar -->
        <button
          class="absolute top-5 left-5 flex items-center gap-2 text-sm font-semibold transition-colors hover:opacity-80"
          style="color:#c9a84c"
          @click="showIntro = true"
        >
          <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12m0 0l7.5-7.5M3 12h18"/></svg>
          Voltar
        </button>

        <LoginForm :initial-tab="initialTab" class="relative z-10" />

      </div>
    </Transition>

  </div>
</template>

<script setup lang="ts">
import LoginForm from '~/components/LoginForm.vue'

definePageMeta({ layout: false })

const showIntro = ref(true)
const initialTab = ref<'login' | 'register'>('register')

function goTo(tab: 'login' | 'register') {
  initialTab.value = tab
  showIntro.value = false
}

const benefits = [
  { emoji: '🍷', text: 'Controle de estoque' },
  { emoji: '💰', text: 'Gest\u00e3o de vendas' },
  { emoji: '👥', text: 'Cadastro de clientes' },
  { emoji: '📊', text: 'Relat\u00f3rios financeiros' },
  { emoji: '📦', text: 'Entrada de mercadorias' },
]

const avatarColors = ['#7d1535', '#9b2335', '#4a0e1f', '#c9a84c']
const avatarInitials = ['A', 'M', 'J', 'K']
</script>

<style scoped>
/* Partícula flutuante */
.particle {
  position: absolute;
  border-radius: 50%;
  opacity: 0.45;
  animation: float linear infinite;
}

@keyframes float {
  0%, 100% { transform: translateY(0px) scale(1); }
  50%       { transform: translateY(-14px) scale(1.1); }
}

/* Animação de entrada dos elementos do intro */
.intro-badge   { animation: fadeUp .55s ease both; }
.intro-icon    { animation: fadeUp .6s .08s ease both; }
.intro-headline{ animation: fadeUp .65s .15s ease both; }
.intro-sub     { animation: fadeUp .65s .22s ease both; }
.intro-pills   { animation: fadeUp .65s .30s ease both; }
.intro-ctas    { animation: fadeUp .65s .38s ease both; }
.intro-proof   { animation: fadeUp .65s .46s ease both; }

@keyframes fadeUp {
  from { opacity: 0; transform: translateY(22px); }
  to   { opacity: 1; transform: translateY(0); }
}

/* Transition: intro sai para cima */
.intro-leave-active { transition: all .45s cubic-bezier(.4,0,.2,1); }
.intro-leave-to     { opacity: 0; transform: translateY(-30px); }
.intro-enter-active { transition: all .45s cubic-bezier(.4,0,.2,1); }
.intro-enter-from   { opacity: 0; transform: translateY(-30px); }

/* Transition: form entra por baixo */
.form-enter-active { transition: all .5s cubic-bezier(.4,0,.2,1) .1s; }
.form-enter-from   { opacity: 0; transform: translateY(30px); }
.form-leave-active { transition: all .35s cubic-bezier(.4,0,.2,1); }
.form-leave-to     { opacity: 0; transform: translateY(30px); }
</style>

<template>
  <div class="min-h-full bg-gray-50/60 p-3 sm:p-8">

    <!-- CABEÃ‡ALHO -->
    <div class="relative rounded-3xl overflow-hidden mb-8 shadow-xl">
      <div class="absolute inset-0" :style="{ background: 'var(--color-primary-bg, linear-gradient(135deg, #7c3aed, #4f46e5))' }" />
      <div class="absolute inset-0 bg-[radial-gradient(ellipse_at_top_right,rgba(255,255,255,0.1),transparent_60%)]" />
      <div class="absolute -top-16 -right-16 w-72 h-72 rounded-full bg-white/[0.03] pointer-events-none" />

      <div class="relative px-4 sm:px-8 pt-5 sm:pt-7 pb-5 sm:pb-7">
        <div class="flex flex-wrap items-start justify-between gap-3 sm:gap-6">
          <div class="flex items-center gap-3 sm:gap-5">
            <div class="flex items-center justify-center w-10 sm:w-14 h-10 sm:h-14 rounded-2xl bg-white/[0.12] backdrop-blur-sm border border-white/20 shadow-lg">
              <svg class="w-5 sm:w-7 h-5 sm:h-7 text-white" fill="none" stroke="currentColor" stroke-width="1.75" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M9 14.25l6-6m4.5-3.493V21.75l-3.75-1.5-3.75 1.5-3.75-1.5-3.75 1.5V4.757c0-1.108.806-2.057 1.907-2.185a48.507 48.507 0 0111.186 0c1.1.128 1.907 1.077 1.907 2.185z"/>
              </svg>
            </div>
            <div>
              <span class="text-xs font-semibold text-white/80 uppercase tracking-widest">Adega</span>
              <h1 class="text-xl sm:text-3xl font-bold text-white tracking-tight leading-none">Vendas</h1>
              <p class="text-sm text-white/70 mt-1.5">
                {{ loading ? 'Carregando...' : `${vendasFiltradas.length} de ${vendas.length} venda(s)` }}
              </p>
            </div>
          </div>

          <div class="flex items-center gap-2 shrink-0">
            <button
              type="button"
              class="inline-flex items-center gap-2 text-sm font-semibold px-3 sm:px-5 py-2.5 rounded-xl transition-all duration-200"
              :class="filtroAberto ? 'bg-white/20 text-white' : 'bg-white/10 text-white hover:bg-white/20 border border-white/15'"
              @click="filtroAberto = !filtroAberto"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2a1 1 0 01-.293.707L13 13.414V19a1 1 0 01-.553.894l-4 2A1 1 0 017 21v-7.586L3.293 6.707A1 1 0 013 6V4z"/></svg>
              <span class="hidden sm:inline">Filtros</span>
              <span v-if="filtrosAtivos > 0" class="inline-flex items-center justify-center min-w-[20px] h-5 px-1 rounded-full bg-gray-950 text-amber-400 text-xs font-black">{{ filtrosAtivos }}</span>
            </button>
            <button
              type="button"
              class="inline-flex items-center gap-2 text-sm font-semibold px-3 sm:px-5 py-2.5 rounded-xl bg-white/10 text-white hover:bg-white/20 border border-white/15 transition-all"
              @click="exportarPDF"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m.75 12l3 3m0 0l3-3m-3 3v-6m-1.5-9H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg>
              <span class="hidden sm:inline">PDF</span>
            </button>
            <button
              type="button"
              class="inline-flex items-center gap-2 text-sm font-bold px-3 sm:px-5 py-2.5 rounded-xl bg-amber-500 text-gray-950 hover:bg-amber-400 shadow-lg transition-all"
              @click="abrirAdicionar"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4v16m8-8H4"/></svg>
              <span class="hidden sm:inline">Nova Venda</span>
            </button>
          </div>
        </div>

        <div class="h-px bg-white/10 my-4 sm:my-6" />

        <div v-if="!loading" class="grid grid-cols-2 sm:grid-cols-4 gap-3">
          <div class="flex flex-col gap-1 bg-white/10 backdrop-blur-sm rounded-2xl px-5 py-4 border border-white/10">
            <span class="text-xs font-semibold text-white/60 uppercase tracking-widest">Total Vendas</span>
            <span class="text-xl font-black text-white">{{ vendas.length }}</span>
            <span class="text-xs text-white/40">registros</span>
          </div>
          <div class="flex flex-col gap-1 bg-amber-400/10 rounded-2xl px-5 py-4 border border-amber-300/20">
            <span class="text-xs font-semibold text-amber-300 uppercase tracking-widest">Faturamento</span>
            <span class="text-xl font-black text-amber-200 truncate">{{ formatCurrency(faturamentoTotal) }}</span>
            <span class="text-xs text-amber-300/50">acumulado</span>
          </div>
          <div class="flex flex-col gap-1 bg-white/[0.07] rounded-2xl px-5 py-4 border border-white/10">
            <span class="text-xs font-semibold text-white/60 uppercase tracking-widest">Ticket Médio</span>
            <span class="text-xl font-black text-white truncate">{{ formatCurrency(ticketMedio) }}</span>
            <span class="text-xs text-white/40">por venda</span>
          </div>
          <div class="flex flex-col gap-1 bg-white/[0.07] rounded-2xl px-5 py-4 border border-white/10">
            <span class="text-xs font-semibold text-white/60 uppercase tracking-widest">Este Mês</span>
            <span class="text-xl font-black text-white">{{ vendasMes }}</span>
            <span class="text-xs text-white/40">venda(s)</span>
          </div>
        </div>
      </div>
    </div>

    <!-- FILTROS -->
    <Transition name="slide-fade">
      <div v-show="filtroAberto" class="bg-white rounded-3xl border border-gray-100 shadow-md mb-6 overflow-hidden">
        <div class="flex items-center justify-between px-7 py-4 border-b border-gray-100 bg-gray-50/70">
          <span class="text-sm font-bold text-gray-700">Filtros</span>
          <button v-if="filtrosAtivos > 0" type="button" class="text-xs font-semibold hover:underline" :style="{ color: 'var(--color-primary)' }" @click="limparFiltros">Limpar todos</button>
        </div>
        <div class="p-7 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
          <div class="sm:col-span-2 flex flex-col gap-1.5">
            <label class="text-xs font-bold text-gray-500 uppercase tracking-widest">Busca</label>
            <div class="relative">
              <svg class="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><path stroke-linecap="round" d="m21 21-4.35-4.35"/></svg>
              <input v-model="filtros.busca" type="text" placeholder="Nome do cliente ou produto..." class="w-full rounded-xl border border-gray-200 pl-10 pr-4 py-2.5 text-sm theme-focus" />
            </div>
          </div>
          <div class="flex flex-col gap-1.5">
            <label class="text-xs font-bold text-gray-500 uppercase tracking-widest">Status</label>
            <div class="flex gap-2 flex-wrap">
              <button
                v-for="op in statusFiltroOpcoes"
                :key="op.value"
                type="button"
                class="flex-1 text-xs font-bold py-2 rounded-xl border transition-colors min-w-[60px]"
                :class="filtros.status === op.value ? 'text-white' : 'border-gray-200 text-gray-500 bg-white theme-status-btn'"
                :style="filtros.status === op.value ? { background: 'var(--color-primary)', borderColor: 'var(--color-primary)' } : {}"
                @click="filtros.status = op.value"
              >{{ op.label }}</button>
            </div>
          </div>
        </div>
      </div>
    </Transition>

    <!-- LOADING -->
    <div v-if="loading" class="flex flex-col items-center justify-center gap-4 py-32">
      <span class="inline-block w-12 h-12 border-4 rounded-full animate-spin" :style="{ borderColor: 'var(--color-primary)', borderTopColor: 'transparent' }" />
      <span class="text-sm text-gray-400 font-medium">Carregando vendas...</span>
    </div>

    <!-- ERRO -->
    <div v-else-if="error" class="text-sm text-red-700 bg-red-50 border border-red-200 rounded-2xl px-6 py-4">{{ error }}</div>

    <!-- TABELA -->
    <div v-else class="bg-white rounded-3xl shadow-md border border-gray-100 overflow-hidden">
      <div class="flex items-center justify-between px-7 py-4 border-b border-gray-100 bg-gray-50/50">
        <span class="text-sm font-semibold text-gray-600"><span class="font-black" :style="{ color: 'var(--color-primary)' }">{{ vendasFiltradas.length }}</span> resultado(s)</span>
        <span class="text-xs text-gray-400">Ordenado por data</span>
      </div>

      <div class="overflow-x-auto">
        <table class="min-w-full text-sm">
          <thead>
            <tr class="bg-gray-50 border-b border-gray-100">
              <th class="text-left px-6 py-4 text-xs font-extrabold text-gray-400 uppercase tracking-widest w-12">#</th>
              <th class="text-left px-5 py-4 text-xs font-extrabold text-gray-400 uppercase tracking-widest">Cliente</th>
              <th class="text-left px-5 py-4 text-xs font-extrabold text-gray-400 uppercase tracking-widest">Produtos</th>
              <th class="text-right px-5 py-4 text-xs font-extrabold text-gray-400 uppercase tracking-widest">Total</th>
              <th class="text-left px-5 py-4 text-xs font-extrabold text-gray-400 uppercase tracking-widest">Pgto / Status</th>
              <th class="text-left px-5 py-4 text-xs font-extrabold text-gray-400 uppercase tracking-widest whitespace-nowrap">Data</th>
              <th class="px-6 py-4 text-right text-xs font-extrabold text-gray-400 uppercase tracking-widest bg-gray-50 w-24">Ações</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-50">
            <tr v-if="vendasFiltradas.length === 0">
              <td colspan="7" class="text-center py-20">
                <div class="flex flex-col items-center gap-3">
                  <svg class="w-14 h-14 text-gray-300" fill="none" stroke="currentColor" stroke-width="1.25" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 14.25l6-6m4.5-3.493V21.75l-3.75-1.5-3.75 1.5-3.75-1.5-3.75 1.5V4.757c0-1.108.806-2.057 1.907-2.185a48.507 48.507 0 0111.186 0c1.1.128 1.907 1.077 1.907 2.185z"/></svg>
                  <span class="text-base font-semibold text-gray-400">Nenhuma venda encontrada</span>
                </div>
              </td>
            </tr>
            <tr v-for="venda in vendasFiltradas" :key="venda.id" class="transition-colors group theme-row">
              <td class="px-6 py-4">
                <span class="inline-flex items-center justify-center w-8 h-8 rounded-full font-black text-xs" :style="{ background: 'var(--color-primary-10)', color: 'var(--color-primary)' }">{{ venda.id }}</span>
              </td>
              <td class="px-5 py-4">
                <div class="flex items-center gap-2.5">
                  <div class="w-8 h-8 rounded-full flex items-center justify-center text-white font-black text-xs shrink-0 select-none" :style="{ background: 'var(--color-primary-bg)' }">
                    {{ (venda.clientes?.nome ?? '?')[0]?.toUpperCase() }}
                  </div>
                  <span class="font-semibold text-gray-800 max-w-[160px] block truncate">{{ venda.clientes?.nome ?? '-' }}</span>
                </div>
              </td>
              <td class="px-5 py-4">
                <div class="flex flex-col gap-1">
                  <div v-for="item in (venda.vendas_itens ?? []).slice(0, 2)" :key="item.produto_id" class="flex items-center gap-1.5 min-w-0">
                    <span class="text-sm font-semibold text-gray-800 max-w-[150px] truncate">{{ item.nome_produto ?? '-' }}</span>
                    <span class="text-xs text-gray-400 shrink-0">{{ item.quantidade }}&times; {{ formatCurrency(item.preco_unitario) }}</span>
                  </div>
                  <span v-if="(venda.vendas_itens?.length ?? 0) > 2" class="text-xs font-semibold" :style="{ color: 'var(--color-primary)' }">+{{ (venda.vendas_itens?.length ?? 0) - 2 }} item(ns)</span>
                  <span v-if="!(venda.vendas_itens?.length)" class="text-sm text-gray-400">-</span>
                </div>
              </td>
              <td class="px-5 py-4 text-right">
                <span class="text-base font-black text-gray-800 whitespace-nowrap">{{ formatCurrency(vendaTotal(venda)) }}</span>
                <p class="text-[11px] text-gray-400">{{ (venda.vendas_itens?.length ?? 0) }} produto(s)</p>
              </td>
              <td class="px-5 py-4">
                <div class="flex flex-col gap-1.5">
                  <span :class="['inline-flex items-center gap-1.5 text-xs font-bold px-2.5 py-1 rounded-full w-fit', statusBadgeClass(venda.status)]">
                    <span :class="['w-1.5 h-1.5 rounded-full', statusDotClass(venda.status)]" />
                    {{ statusLabel(venda.status) }}
                  </span>
                  <span v-if="venda.forma_pagamento" class="text-[11px] font-semibold text-gray-500">{{ venda.forma_pagamento }}</span>
                </div>
              </td>
              <td class="px-5 py-4 text-xs text-gray-500 font-medium whitespace-nowrap">
                <div>{{ formatDate(venda.data_venda) }}</div>
                <div v-if="venda.hora_venda" class="text-[11px] text-gray-400 mt-0.5">{{ venda.hora_venda.slice(0, 5) }}</div>
              </td>
              <td class="px-6 py-4 text-right">
                <div class="flex items-center justify-end gap-1">
                  <button v-if="isAdminOrGerente" type="button" class="w-8 h-8 flex items-center justify-center rounded-full bg-white shadow-sm transition-colors theme-edit-btn" :style="{ color: 'var(--color-primary)' }" @click="editVenda(venda)">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.862 4.487l1.687-1.688a1.875 1.875 0 112.652 2.652L10.582 16.07a4.5 4.5 0 01-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 011.13-1.897l8.932-8.931z"/></svg>
                  </button>
                  <button v-if="isAdmin" type="button" class="w-8 h-8 flex items-center justify-center rounded-full bg-white shadow-sm text-red-400 hover:bg-red-50 transition-colors" @click="confirmarExclusao(venda)">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6M9 7h6m-7 0a1 1 0 01-1-1V5a1 1 0 011-1h8a1 1 0 011 1v1a1 1 0 01-1 1H9z"/></svg>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- MODAL ADICIONAR / EDITAR -->
    <Teleport to="body">
      <Transition name="fade">
        <div v-if="editando !== null || adicionando" class="fixed inset-0 z-50 flex items-center justify-center bg-black/60 backdrop-blur-md px-4 py-4" @click.self="fecharModal">
          <div class="bg-white rounded-3xl shadow-2xl w-full max-w-2xl flex flex-col overflow-hidden" style="max-height:92vh">

            <div class="relative px-8 py-6 shrink-0" :style="{ background: 'var(--color-primary-bg, linear-gradient(135deg, #7c3aed, #4f46e5))' }">
              <div class="relative flex items-center justify-between">
                <div class="flex items-center gap-4">
                  <div class="w-11 h-11 rounded-2xl bg-white/20 border border-white/30 flex items-center justify-center">
                    <svg class="w-5 h-5 text-white/80" fill="none" stroke="currentColor" stroke-width="1.75" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 14.25l6-6m4.5-3.493V21.75l-3.75-1.5-3.75 1.5-3.75-1.5-3.75 1.5V4.757c0-1.108.806-2.057 1.907-2.185a48.507 48.507 0 0111.186 0c1.1.128 1.907 1.077 1.907 2.185z"/></svg>
                  </div>
                  <div>
                    <p class="text-[10px] font-bold text-white/70 uppercase tracking-[0.2em] mb-0.5">{{ adicionando ? 'Registrar' : 'Editar' }}</p>
                    <h2 class="text-xl font-black text-white leading-none">{{ adicionando ? 'Nova Venda' : 'Editar Venda' }}</h2>
                  </div>
                </div>
                <button type="button" class="w-9 h-9 flex items-center justify-center rounded-xl text-gray-400 hover:text-white hover:bg-white/10" @click="fecharModal">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
                </button>
              </div>
            </div>

            <form class="flex flex-col gap-6 px-8 py-7 overflow-y-auto" @submit.prevent="adicionando ? salvarAdicao() : salvarEdicao()">

              <!-- Cliente -->
              <div class="flex flex-col gap-2">
                <div class="flex items-center justify-between">
                  <label class="text-[10px] font-black text-gray-400 uppercase tracking-[0.15em]">Cliente *</label>
                  <button type="button" class="text-xs font-bold hover:underline" :style="{ color: 'var(--color-primary)' }" @click="abrirNovoCliente">+ Novo cliente</button>
                </div>
                <select v-model="form.cliente_id" required class="w-full rounded-xl border-2 px-4 py-3 text-sm font-semibold text-gray-800 bg-gray-50 focus:outline-none" :class="formErrors.cliente_id ? 'border-red-400' : 'border-gray-200 theme-focus'">
                  <option :value="null">Selecione o cliente...</option>
                  <option v-for="c in clientesOpcoes" :key="c.id" :value="c.id">{{ c.nome }}</option>
                </select>
                <p v-if="formErrors.cliente_id" class="text-xs text-red-500 font-semibold">{{ formErrors.cliente_id }}</p>
              </div>

              <!-- Itens do carrinho -->
              <div class="flex flex-col gap-3">
                <div class="flex items-center justify-between">
                  <label class="text-[10px] font-black text-gray-400 uppercase tracking-[0.15em]">Produtos *</label>
                  <button
                    type="button"
                    class="inline-flex items-center gap-2 text-sm font-bold px-4 py-2 rounded-xl text-white shadow-sm transition-all hover:opacity-90 active:scale-95"
                    :style="{ background: 'var(--color-primary-bg)' }"
                    @click="catalogoAberto = true; buscaCatalogo = ''"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 7.125C2.25 6.504 2.754 6 3.375 6h6c.621 0 1.125.504 1.125 1.125v3.75c0 .621-.504 1.125-1.125 1.125h-6a1.125 1.125 0 01-1.125-1.125v-3.75zM14.25 8.625c0-.621.504-1.125 1.125-1.125h5.25c.621 0 1.125.504 1.125 1.125v8.25c0 .621-.504 1.125-1.125 1.125h-5.25a1.125 1.125 0 01-1.125-1.125v-8.25zM3.75 16.125c0-.621.504-1.125 1.125-1.125h5.25c.621 0 1.125.504 1.125 1.125v2.25c0 .621-.504 1.125-1.125 1.125h-5.25a1.125 1.125 0 01-1.125-1.125v-2.25z"/></svg>
                    + Adicionar produto
                  </button>
                </div>

                <p v-if="formErrors.itens" class="text-xs text-red-500 font-semibold">{{ formErrors.itens }}</p>

                <div v-if="formItens.length > 0" class="hidden sm:grid grid-cols-[1fr_72px_140px_32px] gap-2 px-1">
                  <span class="text-[10px] font-bold text-gray-400 uppercase">Produto</span>
                  <span class="text-[10px] font-bold text-gray-400 uppercase text-center">Qtd</span>
                  <span class="text-[10px] font-bold text-gray-400 uppercase text-right">R$ unit.</span>
                  <span />
                </div>

                <div v-for="(item, idx) in formItens" :key="idx" class="flex flex-col gap-2 sm:grid sm:grid-cols-[1fr_72px_140px_32px] sm:gap-2 sm:items-center">
                  <!-- Produto (full width mobile, first col desktop) -->
                  <select v-model="item.produto_id" class="w-full rounded-xl border-2 border-gray-200 px-3 py-2.5 text-sm font-semibold text-gray-800 bg-gray-50 theme-focus" @change="onProdutoItemChange(idx)">
                    <option :value="null">Selecionar...</option>
                    <option v-for="p in produtosOpcoes" :key="p.id" :value="p.id">{{ p.nome }} (estq: {{ p.estoque }})</option>
                  </select>
                  <!-- Mobile: qtd + preço + remover numa linha; Desktop: células individuais do grid -->
                  <div class="flex gap-2 items-center sm:contents">
                    <input v-model.number="item.quantidade" type="number" min="1" placeholder="Qtd" class="w-20 sm:w-full rounded-xl border-2 border-gray-200 px-3 py-2.5 text-sm font-semibold text-gray-800 bg-gray-50 theme-focus text-center shrink-0" />
                    <div class="relative flex-1 sm:flex-none">
                      <span class="absolute left-3 top-1/2 -translate-y-1/2 text-xs font-bold text-gray-400 pointer-events-none select-none">R$</span>
                      <input :value="item.precoStr" type="text" inputmode="numeric" placeholder="0,00" class="w-full rounded-xl border-2 border-gray-200 pl-8 pr-3 py-2.5 text-sm font-semibold text-gray-800 bg-gray-50 theme-focus text-right" @input="onPrecoVendaInput(idx, $event)" />
                    </div>
                    <button type="button" class="w-8 h-9 shrink-0 flex items-center justify-center rounded-xl text-gray-400 hover:text-red-500 hover:bg-red-50 transition-colors" @click="removerItem(idx)">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
                    </button>
                  </div>
                </div>

                <div v-if="formItens.length === 0" class="flex flex-col items-center gap-2 py-8 rounded-2xl border-2 border-dashed border-gray-200">
                  <svg class="w-8 h-8 text-gray-300" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M20.25 7.5l-.625 10.632a2.25 2.25 0 01-2.247 2.118H6.622a2.25 2.25 0 01-2.247-2.118L3.75 7.5M10 11.25h4M3.375 7.5h17.25c.621 0 1.125-.504 1.125-1.125v-1.5c0-.621-.504-1.125-1.125-1.125H3.375c-.621 0-1.125.504-1.125 1.125v1.5c0 .621.504 1.125 1.125 1.125z"/></svg>
                  <span class="text-sm text-gray-400 font-medium">Nenhum produto adicionado</span>
                </div>

                <Transition name="slide-fade">
                  <div v-if="totalCarrinho > 0" class="flex items-center justify-between rounded-2xl px-6 py-4 shadow-lg" :style="{ background: 'var(--color-primary-bg)' }">
                    <div>
                      <p class="text-[10px] font-black text-white/70 uppercase tracking-[0.2em]">Total da venda</p>
                      <p class="text-2xl font-black text-white">{{ formatCurrency(totalCarrinho) }}</p>
                    </div>
                  </div>
                </Transition>
              </div>

              <!-- Pagamento + Status -->
              <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
                <div class="flex flex-col gap-2.5">
                  <label class="text-[10px] font-black text-gray-400 uppercase tracking-[0.15em]">Forma de Pagamento</label>
                  <div class="flex flex-wrap gap-2">
                    <button v-for="fp in formasPagamento" :key="fp" type="button" class="text-xs font-bold px-3 py-2 rounded-xl border-2 transition-all"
                      :class="form.forma_pagamento === fp ? 'bg-gray-900 border-gray-900 text-white' : 'bg-white border-gray-200 text-gray-500 hover:border-gray-400'"
                      @click="form.forma_pagamento = form.forma_pagamento === fp ? '' : fp">{{ fp }}</button>
                  </div>
                </div>
                <div class="flex flex-col gap-2.5">
                  <label class="text-[10px] font-black text-gray-400 uppercase tracking-[0.15em]">Status</label>
                  <div class="flex flex-col gap-2">
                    <button v-for="op in statusOpcoes" :key="op.value" type="button"
                      class="flex items-center gap-2.5 text-sm font-bold py-2.5 px-4 rounded-xl border-2 transition-all text-left"
                      :class="form.status === op.value ? op.activeClass : 'bg-white border-gray-100 text-gray-400 hover:border-gray-300'"
                      @click="form.status = op.value">
                      <span class="w-2 h-2 rounded-full shrink-0" :class="op.dotClass" />
                      {{ op.label }}
                    </button>
                  </div>
                </div>
              </div>

              <!-- Data + Observação -->
              <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div class="flex flex-col gap-2">
                  <label class="text-[10px] font-black text-gray-400 uppercase tracking-[0.15em]">Data da Venda</label>
                  <div class="flex gap-2">
                    <input v-model="form.data_venda" type="date" class="flex-1 rounded-xl border-2 border-gray-200 px-4 py-3 text-sm text-gray-800 bg-gray-50 theme-focus" />
                    <input v-model="form.hora_venda" type="time" class="w-32 rounded-xl border-2 border-gray-200 px-3 py-3 text-sm text-gray-800 bg-gray-50 theme-focus" />
                  </div>
                </div>
                <div class="flex flex-col gap-2">
                  <label class="text-[10px] font-black text-gray-400 uppercase tracking-[0.15em]">Observação</label>
                  <textarea v-model="form.observacoes" rows="3" placeholder="Informações adicionais..." class="w-full rounded-xl border-2 border-gray-200 px-4 py-3 text-sm text-gray-800 placeholder:text-gray-400 bg-gray-50 theme-focus resize-none" />
                </div>
              </div>

              <p v-if="modalError" class="text-sm text-red-600 bg-red-50 border border-red-200 rounded-xl px-4 py-3">{{ modalError }}</p>

              <div class="flex gap-3 pb-1">
                <button type="button" class="flex-1 py-3.5 rounded-xl border-2 border-gray-200 text-gray-500 hover:bg-gray-50 text-sm font-bold" @click="fecharModal">Cancelar</button>
                <AppButton variant="primary" size="md" type="submit" :loading="saving" class="flex-1">
                  {{ adicionando ? 'Registrar Venda' : 'Salvar alterações' }}
                </AppButton>
              </div>
            </form>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- MODAL NOVO CLIENTE RÁPIDO -->
    <Teleport to="body">
      <Transition name="fade">
        <div v-if="adicionandoCliente" class="fixed inset-0 z-[60] flex items-center justify-center bg-black/60 backdrop-blur-md px-4" @click.self="adicionandoCliente = false">
          <div class="bg-white rounded-3xl shadow-2xl w-full max-w-md p-8 flex flex-col gap-5">
            <h3 class="text-lg font-black text-gray-900">Novo Cliente</h3>
            <div class="flex flex-col gap-4">
              <AppInput v-model="formCliente.nome" label="Nome *" placeholder="Nome completo" />
              <p v-if="formCliente.nomeError" class="text-xs text-red-500 -mt-3">{{ formCliente.nomeError }}</p>
              <AppInput v-model="formCliente.telefone" label="Telefone" placeholder="(00) 00000-0000" />
              <AppInput v-model="formCliente.email" label="E-mail" placeholder="email@exemplo.com" type="email" />
            </div>
            <p v-if="clienteModalError" class="text-sm text-red-600 bg-red-50 border border-red-200 rounded-xl px-4 py-3">{{ clienteModalError }}</p>
            <div class="flex gap-3">
              <button type="button" class="flex-1 py-3 rounded-xl border-2 border-gray-200 text-gray-500 text-sm font-bold hover:bg-gray-50" @click="adicionandoCliente = false">Cancelar</button>
              <AppButton variant="primary" size="md" :loading="savingCliente" class="flex-1" @click="salvarNovoCliente">Salvar</AppButton>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- MODAL EXCLUIR -->
    <Teleport to="body">
      <Transition name="fade">
        <div v-if="excluindo" class="fixed inset-0 z-50 flex items-center justify-center bg-black/60 backdrop-blur-md px-4" @click.self="excluindo = null">
          <div class="bg-white rounded-3xl shadow-2xl w-full max-w-sm p-8 flex flex-col gap-5">
            <div class="flex flex-col items-center gap-3 text-center">
              <div class="w-14 h-14 rounded-2xl bg-red-50 flex items-center justify-center">
                <svg class="w-7 h-7 text-red-500" fill="none" stroke="currentColor" stroke-width="1.75" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m-9.303 3.376c-.866 1.5.217 3.374 1.948 3.374h14.71c1.73 0 2.813-1.874 1.948-3.374L13.949 3.378c-.866-1.5-3.032-1.5-3.898 0L2.697 16.126zM12 15.75h.007v.008H12v-.008z"/></svg>
              </div>
              <h3 class="text-lg font-black text-gray-900">Excluir Venda?</h3>
              <p class="text-sm text-gray-500">Essa ação não pode ser desfeita.</p>
            </div>
            <p v-if="deleteError" class="text-sm text-red-600 bg-red-50 border border-red-200 rounded-xl px-4 py-3 text-center">{{ deleteError }}</p>
            <div class="flex gap-3">
              <button type="button" class="flex-1 py-3 rounded-xl border-2 border-gray-200 text-gray-500 text-sm font-bold hover:bg-gray-50" @click="excluindo = null">Cancelar</button>
              <AppButton variant="danger" size="md" :loading="deleting" class="flex-1" @click="executarExclusao">Excluir</AppButton>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- CATÁLOGO DE PRODUTOS -->
    <Teleport to="body">
      <Transition name="fade">
        <div v-if="catalogoAberto" class="fixed inset-0 z-[55] flex flex-col bg-gray-50 overflow-hidden">

          <!-- Cabeçalho -->
          <div class="px-5 sm:px-8 py-5 shrink-0 flex items-center justify-between gap-4" :style="{ background: 'var(--color-primary-bg)' }">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 rounded-2xl bg-white/20 border border-white/30 flex items-center justify-center shrink-0">
                <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" stroke-width="1.75" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 7.125C2.25 6.504 2.754 6 3.375 6h6c.621 0 1.125.504 1.125 1.125v3.75c0 .621-.504 1.125-1.125 1.125h-6a1.125 1.125 0 01-1.125-1.125v-3.75zM14.25 8.625c0-.621.504-1.125 1.125-1.125h5.25c.621 0 1.125.504 1.125 1.125v8.25c0 .621-.504 1.125-1.125 1.125h-5.25a1.125 1.125 0 01-1.125-1.125v-8.25zM3.75 16.125c0-.621.504-1.125 1.125-1.125h5.25c.621 0 1.125.504 1.125 1.125v2.25c0 .621-.504 1.125-1.125 1.125h-5.25a1.125 1.125 0 01-1.125-1.125v-2.25z"/></svg>
              </div>
              <div>
                <p class="text-[10px] font-bold text-white/60 uppercase tracking-[0.2em]">Adega</p>
                <h2 class="text-xl font-black text-white leading-none">Catálogo de Produtos</h2>
              </div>
            </div>
            <button type="button" class="w-9 h-9 flex items-center justify-center rounded-xl text-white/70 hover:text-white hover:bg-white/10 transition-colors shrink-0" @click="catalogoAberto = false">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
            </button>
          </div>

          <!-- Busca -->
          <div class="px-5 sm:px-8 py-4 bg-white border-b border-gray-100 shrink-0">
            <div class="relative max-w-sm">
              <svg class="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400 pointer-events-none" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z"/></svg>
              <input v-model="buscaCatalogo" type="text" placeholder="Buscar produto..." class="w-full rounded-xl border border-gray-200 pl-10 pr-4 py-2.5 text-sm bg-gray-50 theme-focus" />
            </div>
          </div>

          <!-- Grade de produtos -->
          <div class="flex-1 overflow-y-auto px-5 sm:px-8 py-6">
            <p v-if="produtosCatalogo.length === 0" class="text-sm text-gray-400 text-center py-20">Nenhum produto encontrado.</p>
            <div v-else class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-4">
              <button
                v-for="p in produtosCatalogo"
                :key="p.id"
                type="button"
                class="relative bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden text-left transition-all duration-150 hover:shadow-md hover:-translate-y-0.5 active:scale-95 focus:outline-none catalog-card"
                :class="p.estoque <= 0 ? 'opacity-60' : ''"
                @click="selecionarDoCatalogo(p); catalogoAberto = false"
              >
                <!-- Foto -->
                <div class="w-full aspect-square bg-gray-50 overflow-hidden">
                  <img v-if="p.foto_url" :src="p.foto_url" :alt="p.nome" class="w-full h-full object-cover" />
                  <div v-else class="w-full h-full flex items-center justify-center">
                    <svg class="w-10 h-10 text-gray-200" fill="none" stroke="currentColor" stroke-width="1.25" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="m2.25 15.75 5.159-5.159a2.25 2.25 0 0 1 3.182 0l5.159 5.159m-1.5-1.5 1.409-1.409a2.25 2.25 0 0 1 3.182 0l2.909 2.909m-18 3.75h16.5a1.5 1.5 0 0 0 1.5-1.5V6a1.5 1.5 0 0 0-1.5-1.5H3.75A1.5 1.5 0 0 0 2.25 6v12a1.5 1.5 0 0 0 1.5 1.5Zm10.5-11.25h.008v.008h-.008V8.25Zm.375 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Z"/></svg>
                  </div>
                </div>

                <!-- Info -->
                <div class="px-3 pt-2.5 pb-3 flex flex-col gap-1">
                  <p class="text-xs font-bold text-gray-800 leading-snug line-clamp-2">{{ p.nome }}</p>
                  <p class="text-sm font-black" :style="{ color: 'var(--color-primary)' }">{{ formatCurrency(p.preco) }}</p>
                  <div class="flex items-center justify-between mt-0.5">
                    <span class="text-[11px] font-semibold" :class="p.estoque <= 0 ? 'text-red-500' : p.estoque <= 5 ? 'text-amber-500' : 'text-emerald-600'">
                      {{ p.estoque <= 0 ? 'Sem estoque' : `Estq: ${p.estoque}` }}
                    </span>
                  </div>
                </div>

                <!-- Badge qtd no carrinho -->
                <div v-if="qtdNoCarrinho(p.id) > 0" class="absolute top-2 right-2 min-w-[22px] h-[22px] px-1 rounded-full flex items-center justify-center text-[11px] font-black text-white shadow" :style="{ background: 'var(--color-primary)' }">
                  {{ qtdNoCarrinho(p.id) }}
                </div>
              </button>
            </div>
          </div>

          <!-- Rodapé -->
          <div class="px-5 sm:px-8 py-4 bg-white border-t border-gray-100 shrink-0 flex items-center justify-between gap-4">
            <span v-if="formItens.filter(i => i.produto_id).length > 0" class="text-sm text-gray-500 font-medium">
              <span class="font-black" :style="{ color: 'var(--color-primary)' }">{{ formItens.filter(i => i.produto_id).length }}</span> produto(s) no carrinho
            </span>
            <span v-else class="text-sm text-gray-400">Clique em um produto para adicionar ao carrinho</span>
            <button type="button" class="inline-flex items-center gap-2 text-sm font-bold px-5 py-2.5 rounded-xl text-white transition-colors" :style="{ background: 'var(--color-primary)' }" @click="catalogoAberto = false">
              <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
              Confirmar seleção
            </button>
          </div>

        </div>
      </Transition>
    </Teleport>

  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { createSupabaseClient } from '~/lib/supabase'
import { useAdmin } from '~/composables/useAdmin'
import { useEmpresa } from '~/composables/useEmpresa'
import AppButton from '~/components/AppButton.vue'
import AppInput from '~/components/AppInput.vue'
import jsPDF from 'jspdf'
import autoTable from 'jspdf-autotable'

interface ClienteOpcao { id: number; nome: string }
interface ProdutoOpcao { id: number; nome: string; preco: number; estoque: number; foto_url: string | null }
interface ItemVenda { produto_id: number; quantidade: number; preco_unitario: number; valor_total?: number | null; nome_produto?: string }
interface Venda {
  id: number; cliente_id: number; forma_pagamento: string | null; status: string | null
  observacoes: string | null; data_venda: string | null; hora_venda: string | null; created_at: string | null
  clientes: { nome: string } | null; vendas_itens: ItemVenda[]
}
interface FormItem { produto_id: number | null; quantidade: number; preco_unitario: number; precoStr: string }

const supabase = createSupabaseClient()
const { empresaId, loadEmpresa } = useEmpresa()
const { isAdmin, isAdminOrGerente } = useAdmin()

const vendas         = ref<Venda[]>([])
const clientesOpcoes = ref<ClienteOpcao[]>([])
const produtosOpcoes = ref<ProdutoOpcao[]>([])
const loading        = ref(true)
const error          = ref<string | null>(null)

const editando    = ref<Venda | null>(null)
const adicionando = ref(false)
const saving      = ref(false)
const modalError  = ref<string | null>(null)

const excluindo   = ref<Venda | null>(null)
const deleting    = ref(false)
const deleteError = ref<string | null>(null)

const adicionandoCliente = ref(false)
const savingCliente      = ref(false)
const clienteModalError  = ref<string | null>(null)
const formCliente = reactive({ nome: '', telefone: '', email: '', nomeError: '' })

function abrirNovoCliente() {
  Object.assign(formCliente, { nome: '', telefone: '', email: '', nomeError: '' })
  clienteModalError.value = null
  adicionandoCliente.value = true
}

async function salvarNovoCliente() {
  formCliente.nomeError = ''
  if (!formCliente.nome.trim()) { formCliente.nomeError = 'O nome é obrigatório.'; return }
  savingCliente.value = true; clienteModalError.value = null
  const { data, error: e } = await supabase
    .from('clientes')
    .insert({ nome: formCliente.nome.trim(), telefone: formCliente.telefone.trim() || null, email: formCliente.email.trim() || null, ativo: true, empresa_id: empresaId.value! })
    .select('id, nome').single()
  savingCliente.value = false
  if (e) { clienteModalError.value = e.message; return }
  clientesOpcoes.value = [...clientesOpcoes.value, data as ClienteOpcao].sort((a, b) => a.nome.localeCompare(b.nome))
  form.cliente_id = (data as ClienteOpcao).id
  adicionandoCliente.value = false
}

const form = reactive({ cliente_id: null as number | null, forma_pagamento: '', status: 'concluida', observacoes: '', data_venda: '', hora_venda: '' })
const formItens  = ref<FormItem[]>([])
const formErrors = reactive({ cliente_id: '', itens: '' })

const filtroAberto = ref(false)
const filtros      = reactive({ busca: '', status: '' })

const statusFiltroOpcoes = [
  { label: 'Todos', value: '' }, { label: 'Concluída', value: 'concluida' },
  { label: 'Pendente', value: 'pendente' }, { label: 'Cancelada', value: 'cancelada' },
]
const formasPagamento = ['Dinheiro', 'Pix', 'Cartão de Débito', 'Cartão de Crédito', 'Boleto', 'Transferência']
const statusOpcoes = [
  { label: 'Concluída', value: 'concluida', dotClass: 'bg-green-500', activeClass: 'bg-green-50 border-green-400 text-green-800' },
  { label: 'Pendente',   value: 'pendente',   dotClass: 'bg-amber-500', activeClass: 'bg-amber-50 border-amber-400 text-amber-800' },
  { label: 'Cancelada',  value: 'cancelada',  dotClass: 'bg-red-500',   activeClass: 'bg-red-50 border-red-400 text-red-800' },
]

const catalogoAberto = ref(false)
const buscaCatalogo  = ref('')

function adicionarItem() { formItens.value.push({ produto_id: null, quantidade: 1, preco_unitario: 0, precoStr: '' }) }
function removerItem(idx: number) { formItens.value.splice(idx, 1) }
function onPrecoVendaInput(idx: number, e: Event) {
  const el = e.target as HTMLInputElement
  const digits = el.value.replace(/\D/g, '')
  if (!digits) { formItens.value[idx].precoStr = ''; formItens.value[idx].preco_unitario = 0; el.value = ''; return }
  const cents = parseInt(digits, 10)
  const formatted = (cents / 100).toFixed(2).replace('.', ',')
  formItens.value[idx].precoStr = formatted
  formItens.value[idx].preco_unitario = cents / 100
  el.value = formatted
}
function onProdutoItemChange(idx: number) {
  const item = formItens.value[idx]
  if (!item.produto_id) return
  const prod = produtosOpcoes.value.find(p => p.id === item.produto_id)
  if (prod) { item.preco_unitario = prod.preco; item.precoStr = prod.preco.toFixed(2).replace('.', ',') }
}

const produtosCatalogo = computed(() => {
  const q = buscaCatalogo.value.trim().toLowerCase()
  return q ? produtosOpcoes.value.filter(p => p.nome.toLowerCase().includes(q)) : produtosOpcoes.value
})

function qtdNoCarrinho(produtoId: number): number {
  return formItens.value.filter(i => i.produto_id === produtoId).reduce((s, i) => s + i.quantidade, 0)
}

function selecionarDoCatalogo(produto: ProdutoOpcao) {
  const existing = formItens.value.find(i => i.produto_id === produto.id)
  if (existing) { existing.quantidade++ } else {
    formItens.value.push({ produto_id: produto.id, quantidade: 1, preco_unitario: produto.preco, precoStr: produto.preco.toFixed(2).replace('.', ',') })
  }
}

const totalCarrinho    = computed(() => formItens.value.reduce((s, i) => s + (i.quantidade || 0) * (i.preco_unitario || 0), 0))
const faturamentoTotal = computed(() => vendas.value.reduce((s, v) => s + vendaTotal(v), 0))
const ticketMedio      = computed(() => vendas.value.length ? faturamentoTotal.value / vendas.value.length : 0)
const vendasMes        = computed(() => {
  const now = new Date()
  return vendas.value.filter(v => { if (!v.data_venda) return false; const d = new Date(v.data_venda); return d.getFullYear() === now.getFullYear() && d.getMonth() === now.getMonth() }).length
})
const filtrosAtivos   = computed(() => (filtros.busca ? 1 : 0) + (filtros.status ? 1 : 0))
const vendasFiltradas = computed(() =>
  vendas.value.filter(v => {
    if (filtros.status && v.status !== filtros.status) return false
    if (filtros.busca.trim()) {
      const q = filtros.busca.toLowerCase()
      return (v.clientes?.nome ?? '').toLowerCase().includes(q) || (v.vendas_itens ?? []).some(i => (i.nome_produto ?? '').toLowerCase().includes(q))
    }
    return true
  })
)
function limparFiltros() { filtros.busca = ''; filtros.status = '' }

function formatCurrency(val: number | null | undefined): string {
  if (val == null) return '-'
  return val.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })
}
function formatDate(iso: string | null): string {
  if (!iso) return '-'
  const [y, m, d] = iso.slice(0, 10).split('-').map(Number)
  return new Date(y, m - 1, d).toLocaleDateString('pt-BR', { day: '2-digit', month: '2-digit', year: 'numeric' })
}
function toDateLocal(iso: string | null): string { if (!iso) return ''; return iso.slice(0, 10) }
function statusLabel(s: string | null): string { return s === 'concluida' ? 'Concluída' : s === 'pendente' ? 'Pendente' : s === 'cancelada' ? 'Cancelada' : s ?? '-' }
function statusBadgeClass(s: string | null): string { return s === 'concluida' ? 'bg-green-100 text-green-700' : s === 'pendente' ? 'bg-amber-100 text-amber-700' : s === 'cancelada' ? 'bg-red-100 text-red-700' : 'bg-gray-100 text-gray-500' }
function statusDotClass(s: string | null): string { return s === 'concluida' ? 'bg-green-500' : s === 'pendente' ? 'bg-amber-500' : s === 'cancelada' ? 'bg-red-500' : 'bg-gray-400' }
function vendaTotal(v: Venda): number { return (v.vendas_itens ?? []).reduce((s, i) => s + (i.valor_total ?? (i.quantidade * i.preco_unitario)), 0) }

onMounted(async () => { await loadEmpresa(); await Promise.all([fetchVendas(), fetchOpcoes()]) })

async function fetchVendas() {
  if (!empresaId.value) return
  loading.value = true
  const { data, error: fetchError } = await supabase
    .from('vendas')
    .select('id, cliente_id, forma_pagamento, status, observacoes, data_venda, hora_venda, created_at, clientes(nome), vendas_itens(id, produto_id, quantidade, preco_unitario, valor_total)')
    .eq('empresa_id', empresaId.value!)
    .order('data_venda', { ascending: false })
  loading.value = false
  if (fetchError) { error.value = fetchError.message; return }
  const rows = (data ?? []) as Venda[]
  const produtoIds = [...new Set(rows.flatMap(v => (v.vendas_itens ?? []).map(i => i.produto_id).filter(Boolean)))]
  let nomesMap: Record<number, string> = {}
  if (produtoIds.length > 0) {
    const { data: prods } = await supabase.from('produtos_casa_racao').select('id, nome').in('id', produtoIds)
    for (const p of prods ?? []) nomesMap[p.id] = p.nome
  }
  for (const v of rows) for (const item of v.vendas_itens ?? []) item.nome_produto = item.produto_id ? (nomesMap[item.produto_id] ?? '?') : undefined
  vendas.value = rows
}

async function fetchOpcoes() {
  if (!empresaId.value) return
  const [{ data: clis }, { data: prods }] = await Promise.all([
    supabase.from('clientes').select('id, nome').eq('ativo', true).eq('empresa_id', empresaId.value!).order('nome'),
    supabase.from('produtos_casa_racao').select('id, nome, preco, estoque, foto_url').eq('ativo', true).eq('empresa_id', empresaId.value!).order('nome'),
  ])
  clientesOpcoes.value = (clis ?? []) as ClienteOpcao[]
  produtosOpcoes.value = (prods ?? []) as ProdutoOpcao[]
}

function abrirAdicionar() {
  adicionando.value = true; editando.value = null; modalError.value = null
  formErrors.cliente_id = ''; formErrors.itens = ''
  const nowTime = new Date().toTimeString().slice(0, 5)
  Object.assign(form, { cliente_id: null, forma_pagamento: '', status: 'concluida', observacoes: '', data_venda: new Date().toLocaleDateString('en-CA'), hora_venda: nowTime })
  formItens.value = []
}
function fecharModal() { editando.value = null; adicionando.value = false }

function editVenda(v: Venda) {
  editando.value = v; modalError.value = null; formErrors.cliente_id = ''; formErrors.itens = ''
  Object.assign(form, { cliente_id: v.cliente_id, forma_pagamento: v.forma_pagamento ?? '', status: v.status ?? 'concluida', observacoes: v.observacoes ?? '', data_venda: toDateLocal(v.data_venda), hora_venda: v.hora_venda?.slice(0, 5) ?? '' })
  formItens.value = (v.vendas_itens ?? []).map(i => ({ produto_id: i.produto_id, quantidade: i.quantidade, preco_unitario: i.preco_unitario, precoStr: i.preco_unitario.toFixed(2).replace('.', ',') }))
}

function validateForm(): boolean {
  formErrors.cliente_id = ''; formErrors.itens = ''
  let ok = true
  if (!form.cliente_id) { formErrors.cliente_id = 'Selecione o cliente.'; ok = false }
  if (formItens.value.filter(i => i.produto_id && i.quantidade > 0).length === 0) { formErrors.itens = 'Adicione ao menos um produto.'; ok = false }
  return ok
}

async function salvarAdicao() {
  if (!validateForm()) return
  saving.value = true; modalError.value = null
  const itens = formItens.value.filter(i => i.produto_id && i.quantidade > 0)
  const { data: vendaData, error: insertError } = await supabase
    .from('vendas')
    .insert({ cliente_id: form.cliente_id!, forma_pagamento: form.forma_pagamento || null, status: form.status, observacoes: form.observacoes.trim() || null, data_venda: form.data_venda || null, hora_venda: form.hora_venda || null, empresa_id: empresaId.value!, veiculo_id: null, preco_veiculo: null })
    .select('id').single()
  if (insertError) { modalError.value = insertError.message; saving.value = false; return }
  const vendaId = (vendaData as { id: number }).id
  const { error: itensError } = await supabase.from('vendas_itens').insert(
    itens.map(i => ({ venda_id: vendaId, produto_id: i.produto_id!, quantidade: i.quantidade, preco_unitario: i.preco_unitario }))
  )
  if (itensError) { modalError.value = itensError.message; saving.value = false; return }
  if (form.status === 'concluida') await decrementarEstoque(itens)
  saving.value = false; adicionando.value = false
  await Promise.all([fetchVendas(), fetchOpcoes()])
}

async function salvarEdicao() {
  if (!editando.value || !validateForm()) return
  saving.value = true; modalError.value = null
  const itens = formItens.value.filter(i => i.produto_id && i.quantidade > 0)
  const statusAnterior = editando.value.status
  const itensAnteriores = editando.value.vendas_itens ?? []
  const { error: updateError } = await supabase.from('vendas').update({ cliente_id: form.cliente_id!, forma_pagamento: form.forma_pagamento || null, status: form.status, observacoes: form.observacoes.trim() || null, data_venda: form.data_venda || null, hora_venda: form.hora_venda || null }).eq('id', editando.value.id)
  if (updateError) { modalError.value = updateError.message; saving.value = false; return }
  await supabase.from('vendas_itens').delete().eq('venda_id', editando.value.id)
  if (itens.length > 0) await supabase.from('vendas_itens').insert(itens.map(i => ({ venda_id: editando.value!.id, produto_id: i.produto_id!, quantidade: i.quantidade, preco_unitario: i.preco_unitario })))
  if (statusAnterior === 'concluida') await reverterEstoque(itensAnteriores)
  if (form.status === 'concluida')   await decrementarEstoque(itens)
  saving.value = false; editando.value = null
  await Promise.all([fetchVendas(), fetchOpcoes()])
}

async function decrementarEstoque(itens: FormItem[]) {
  for (const item of itens) {
    if (!item.produto_id) continue
    const prod = produtosOpcoes.value.find(p => p.id === item.produto_id)
    if (!prod) continue
    await supabase.from('produtos_casa_racao').update({ estoque: Math.max(0, prod.estoque - item.quantidade) }).eq('id', item.produto_id)
  }
}

async function reverterEstoque(itens: ItemVenda[]) {
  for (const item of itens) {
    if (!item.produto_id) continue
    const { data: prod } = await supabase.from('produtos_casa_racao').select('estoque').eq('id', item.produto_id).single()
    if (!prod) continue
    await supabase.from('produtos_casa_racao').update({ estoque: (prod.estoque ?? 0) + item.quantidade }).eq('id', item.produto_id)
  }
}

function confirmarExclusao(v: Venda) { excluindo.value = v; deleteError.value = null }

async function executarExclusao() {
  if (!excluindo.value) return
  deleting.value = true; deleteError.value = null
  const vp = excluindo.value
  if (vp.status === 'concluida') await reverterEstoque(vp.vendas_itens ?? [])
  const { error: deleteErr } = await supabase.from('vendas').delete().eq('id', vp.id)
  deleting.value = false
  if (deleteErr) { deleteError.value = deleteErr.message; return }
  excluindo.value = null
  await Promise.all([fetchVendas(), fetchOpcoes()])
}

function exportarPDF() {
  const doc = new jsPDF({ orientation: 'landscape', unit: 'pt', format: 'a4' })
  const now = new Date()
  const dataGeracao = now.toLocaleDateString('pt-BR', { day: '2-digit', month: '2-digit', year: 'numeric', hour: '2-digit', minute: '2-digit' })
  doc.setFillColor(91, 33, 182)
  doc.rect(0, 0, doc.internal.pageSize.getWidth(), 56, 'F')
  doc.setTextColor(255, 255, 255)
  doc.setFontSize(20); doc.setFont('helvetica', 'bold')
  doc.text('Adega - Relatório de Vendas', 40, 34)
  doc.setFontSize(9); doc.setFont('helvetica', 'normal')
  doc.text(`Gerado em: ${dataGeracao}`, 40, 48)
  const resumoY = 74
  doc.setTextColor(91, 33, 182); doc.setFontSize(9); doc.setFont('helvetica', 'bold')
  const fat = vendasFiltradas.value.reduce((s, v) => s + vendaTotal(v), 0)
  doc.text(`Total: ${vendasFiltradas.value.length} venda(s) | Faturamento: ${formatCurrency(fat)}`, 40, resumoY)
  autoTable(doc, {
    startY: resumoY + 14,
    head: [['#', 'Cliente', 'Produtos', 'Total', 'Pagamento', 'Status', 'Data']],
    body: vendasFiltradas.value.map(v => [
      String(v.id), v.clientes?.nome ?? '-',
      (v.vendas_itens ?? []).map(i => `${i.nome_produto ?? '?'} - ${i.quantidade}x ${formatCurrency(i.preco_unitario)}`).join('\n') || '-',
      formatCurrency(vendaTotal(v)), v.forma_pagamento ?? '-', statusLabel(v.status), formatDate(v.data_venda),
    ]),
    headStyles: { fillColor: [91, 33, 182], textColor: 255, fontStyle: 'bold', fontSize: 8 },
    bodyStyles: { fontSize: 8, textColor: [30, 30, 30] },
    alternateRowStyles: { fillColor: [245, 243, 255] },
    columnStyles: { 0: { cellWidth: 28, halign: 'center' }, 3: { cellWidth: 70, halign: 'right' }, 4: { cellWidth: 80 }, 5: { cellWidth: 60, halign: 'center' }, 6: { cellWidth: 90 } },
    margin: { left: 40, right: 40 },
  })
  const pageCount = (doc.internal as any).getNumberOfPages()
  for (let i = 1; i <= pageCount; i++) {
    doc.setPage(i); doc.setFontSize(8); doc.setFont('helvetica', 'normal'); doc.setTextColor(150, 150, 150)
    doc.text(`Página ${i} de ${pageCount}`, doc.internal.pageSize.getWidth() / 2, doc.internal.pageSize.getHeight() - 16, { align: 'center' })
  }
  doc.save(`vendas_${now.getFullYear()}${String(now.getMonth()+1).padStart(2,'0')}${String(now.getDate()).padStart(2,'0')}.pdf`)
}
</script>

<style scoped>
.fade-enter-active, .fade-leave-active { transition: opacity 0.2s ease; }
.fade-enter-from, .fade-leave-to { opacity: 0; }
.slide-fade-enter-active { transition: all 0.2s ease; }
.slide-fade-leave-active { transition: all 0.15s ease; }
.slide-fade-enter-from, .slide-fade-leave-to { transform: translateY(-8px); opacity: 0; }
/* Theme-aware interactive states */
.theme-focus:focus { border-color: var(--color-primary, #7c3aed) !important; box-shadow: 0 0 0 2px var(--color-primary-20, rgba(124,58,237,0.2)); outline: none; }
.theme-row:hover { background: var(--color-primary-5, rgba(124,58,237,0.05)); }
.theme-status-btn:hover { border-color: var(--color-primary, #7c3aed) !important; color: var(--color-primary, #7c3aed) !important; }
.theme-edit-btn:hover { background: var(--color-primary-10, rgba(124,58,237,0.1)); }
.theme-add-btn:hover { background: var(--color-primary-10, rgba(124,58,237,0.1)) !important; }
.catalog-card:focus-visible { box-shadow: 0 0 0 3px var(--color-primary-30, rgba(124,58,237,0.3)); }
</style>
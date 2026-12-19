@extends('layouts.main')

@section('title')
@t('welcome.title')
@endsection

@section('content')
<div class="absolute-fill">
  <div class="bg absolute-fill"></div>
  <div class="bg-dots"></div>
</div>

<div class="relative z-1 flex-column align-center justify-center g-15 w-100 p-2 lg:p-4">
  <img src="{{ asset('/img/text_logo.png') }}" alt="dframework" class="welcome-logo">

  <div class="welcome-grid flex-column w-100">

    <a class="card card-main lg:flex-row flex-column bdr-1 border-s card-link pointer" href="https://github.com/dstrn-xyz/docs" target="_blank">

      <div class="card-graphic relative">
        <div class="mock-chrome z-1">
          <div class="mock-chrome-bar flex-row align-center">
            <span class="mock-dot bdr-circle"></span>
            <span class="mock-dot bdr-circle"></span>
            <span class="mock-dot bdr-circle"></span>
            <div class="mock-url-bar flex-1"></div>
          </div>
          <div class="mock-body flex-row">
            <div class="mock-sidebar flex-column">
              <img src="{{ asset('/img/text_logo.png') }}" alt="dframework" class="mb-025 w-60">
              <div class="mock-line w-80"></div>
              <div class="mock-line w-50"></div>
              <div class="mock-line w-70"></div>
              <div class="mock-line w-60"></div>
              <div class="mock-line w-40"></div>
              <div class="mock-line w-75"></div>
              <div class="mock-line w-55"></div>
            </div>
            <div class="mock-content flex-column flex-1">
              <div class="mock-heading"></div>
              <div class="mock-accent-line"></div>
              <div class="mock-line w-100 mt-05"></div>
              <div class="mock-line w-90"></div>
              <div class="mock-line w-95"></div>
              <div class="mock-line w-80"></div>
              <div class="mock-line w-85 mt-05"></div>
              <div class="mock-line w-100"></div>
              <div class="mock-line w-70"></div>
            </div>
          </div>
        </div>
        <div class="card-glow absolute no-events z-0"></div>
      </div>

      <div class="card-info flex-1 flex-column justify-between g-075">
        <div class="flex-column g-075">
          <div class="card-header flex-row align-center g-075">
            <div class="card-icon flex-center bdr-circle">
              <i class="dstrn-document-line text-accent"></i>
            </div>
            <h2 class="card-title">@t('welcome.documentation_title')</h2>
          </div>
          <p class="card-desc">@t('welcome.documentation_desc')</p>
        </div>
        <div class="flex-row justify-end align-end">
          <div class="card-arrow flex-center bdr-circle pointer">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/>
            </svg>
          </div>
        </div>
      </div>
    </a>

    <div class="cards-row md:flex-row flex-column g-125">

      <a class="card card-sm flex-1 flex-column justify-between g-075 bdr-1 border-s card-link pointer" href="https://github.com/dstrn-xyz/framework" target="_blank">
        <div class="flex-column g-075">
          <div class="card-header flex-row align-center g-075">
            <div class="card-icon flex-center bdr-circle">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 0C5.37 0 0 5.37 0 12c0 5.31 3.435 9.795 8.205 11.385.6.105.825-.255.825-.57 0-.285-.015-1.23-.015-2.235-3.015.555-3.795-.735-4.035-1.41-.135-.345-.72-1.41-1.23-1.695-.42-.225-1.02-.78-.015-.795.945-.015 1.62.87 1.845 1.23 1.08 1.815 2.805 1.305 3.495.99.105-.78.42-1.305.765-1.605-2.67-.3-5.46-1.335-5.46-5.925 0-1.305.465-2.385 1.23-3.225-.12-.3-.54-1.53.12-3.18 0 0 1.005-.315 3.3 1.23.96-.27 1.98-.405 3-.405s2.04.135 3 .405c2.295-1.56 3.3-1.23 3.3-1.23.66 1.65.24 2.88.12 3.18.765.84 1.23 1.905 1.23 3.225 0 4.605-2.805 5.625-5.475 5.925.435.375.81 1.095.81 2.22 0 1.605-.015 2.895-.015 3.3 0 .315.225.69.825.57A12.02 12.02 0 0 0 24 12c0-6.63-5.37-12-12-12z"/>
              </svg>
            </div>
            <h3 class="card-title">@t('welcome.github_title')</h3>
          </div>
          <p class="card-desc">@t('welcome.github_desc')</p>
        </div>
        <div class="flex-row justify-end align-end">
          <div class="card-arrow flex-center bdr-circle pointer">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/>
            </svg>
          </div>
        </div>
      </a>

      <a class="card card-sm flex-1 flex-column justify-between g-075 bdr-1 border-s card-link pointer" href="https://discord.gg/VNPM87BFch" target="_blank">
        <div class="flex-column g-075">
          <div class="card-header flex-row align-center g-075">
            <div class="card-icon flex-center bdr-circle">
              <i class="dstrn-group-line text-accent"></i>
            </div>
            <h3 class="card-title">@t('welcome.community_title')</h3>
          </div>
          <p class="card-desc">@t('welcome.community_desc')</p>
        </div>
        <div class="flex-row justify-end align-end">
          <div class="card-arrow flex-center bdr-circle pointer">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/>
            </svg>
          </div>
        </div>
      </a>

    </div>
  </div>

  <footer class="flex-row align-center g-1 fs-075 text-content-d py-05">
    <span>dframework <strong class="text-accent">v{{ version ?? 'v0.0.0' }}</strong></span>
    <span class="footer-sep"></span>
    <span>node <strong class="text-accent">{{ node_version ?? 'v0.0.0' }}</strong></span>
    <span class="footer-sep"></span>
    <div class="flex-row align-center g-05">
      <a href="{{ route('locale.set', { locale: 'en' }) }}" class="no-decorations pointer {{ locale === 'en' ? ' text-accent' : 'text-content' }}">en</a>
      <span>/</span>
      <a href="{{ route('locale.set', { locale: 'ja' }) }}" class="no-decorations pointer {{ locale === 'ja' ? ' text-accent' : 'text-content' }}">ja</a>
    </div>
  </footer>

</div>
@endsection
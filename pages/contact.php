<div id="contactOverlay" class="modal-overlay">
    <div class="modal-backdrop" id="contactBackdrop"></div>

    <div class="contact-modal">

      <div class="contact-modal-header">
        <div>
          <span class="modal-label">CARTHA CARS</span>
          <div class="modal-title-text">Nous Contacter</div>
        </div>
        <button class="config-close" id="contactClose" aria-label="Fermer">✕</button>
      </div>

      <div class="contact-body">

        <!-- LEFT — FORMULAIRE DE CONTACT -->
        <div class="contact-left">
          <form id="contactForm" novalidate>
            <div class="form-group">
              <label class="form-label" for="fname">Nom complet</label>
              <input class="form-input" type="text" id="fname" placeholder="Votre nom complet" autocomplete="name">
              <span class="form-error" id="fnameErr"></span>
            </div>
            <div class="form-group">
              <label class="form-label" for="femail">Adresse e-mail</label>
              <input class="form-input" type="email" id="femail" placeholder="votre@email.com" autocomplete="email">
              <span class="form-error" id="femailErr"></span>
            </div>
            <div class="form-group">
              <label class="form-label" for="fphone">
                Téléphone <span class="form-optional">(optionnel)</span>
              </label>
              <input class="form-input" type="tel" id="fphone" placeholder="+216 99 115 308" autocomplete="tel">
            </div>
            <div class="form-group">
              <label class="form-label" for="fmessage">Message</label>
              <textarea class="form-input form-textarea" id="fmessage"
                placeholder="Parlez-nous de votre configuration idéale..." rows="4"></textarea>
              <span class="form-error" id="fmessageErr"></span>
            </div>
            <button type="submit" class="form-submit">Envoyer →</button>
          </form>

          <div id="formSuccess" class="form-success">
            <div class="form-success-check">✓</div>
            <div class="form-success-title">Message Reçu</div>
            <div class="form-success-sub">
              Notre équipe vous contactera sous 24 heures pour discuter de votre demande.
            </div>
          </div>
        </div>

        <!-- RIGHT — INFOS + DIRECTION -->
        <div class="contact-right">

          <div class="contact-info-section">
            <div class="contact-info-group">
              <div class="contact-info-label">Siège Social</div>
              <div class="contact-info-value">Avenue Habib Bourguiba<br>Tunis 1000, Tunisie</div>
            </div>
            <div class="contact-info-group">
              <div class="contact-info-label">Téléphone</div>
              <div class="contact-info-value">+216 99 115 308</div>
            </div>
            <div class="contact-info-group">
              <div class="contact-info-label">E-mail</div>
              <div class="contact-info-value">contact@carthacars.com</div>
            </div>
          </div>

          <div class="founders-section">
            <div class="founders-header">Direction</div>
            <div class="founders-grid">
  
  	<div class="founders-grid">
    <!-- Fondateur 1 -->
    	<div class="founder-card">
      	<div class="founder-avatar">YT</div>
      	<div class="founder-info">
        <div class="founder-name">Tlili Yassmine</div>
        <div class="founder-title">Co-Fondateur &amp; PDG</div>
      </div>
    </div>

    <!-- Fondateur 2 -->
    <div class="founder-card">
      <div class="founder-avatar">RB</div>
      <div class="founder-info">
        <div class="founder-name">Ranim Boudhrioua</div>
        <div class="founder-title">Co-Fondateur &amp; Directeur Technique</div>
      </div>
    </div>
  </div>
</div>


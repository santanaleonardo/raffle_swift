import Foundation

public typealias Long = Int64

public enum Constantes {
    public static let homeAdBlockBanner = "ca-app-pub-8715824453419636/1576051957"
    public static let shareAdBlockBanner = "ca-app-pub-8715824453419636/2362596618"
    public static let homeAdBlockOpen = "ca-app-pub-8715824453419636/8239759156"
    public static let resultAdBlockBanner = "ca-app-pub-8715824453419636/8616630655"
    public static let interstitialAd = "ca-app-pub-8715824453419636/5621334677"
    public static let urlApp = "https://play.google.com/store/apps/details?id=br.com.b8.raffle"
    public static let urlMarket = "https://play.google.com/store/apps/dev?id=5469059017930819529"

    public static let urlAppGalaxy = "https://apps.samsung.com/appquery/appDetail.as?appId=br.com.b8.raffle"
    public static let urlAppXiaomi = "https://global.app.mi.com/details?lo=ID&la=en_US&id=br.com.b8.raffle"
    public static let urlMarketGalaxy = "https://apps.samsung.com/appquery/appDetail.as?appId=br.com.b8.raffle"
    public static let urlMarketXiaomi = "https://global.app.mi.com/developer?lo=ID&la=en_US&id=1080205&developerName=Leonardo%20Santana&publisherName=Leonardo%20Santana&packageName=br.com.b8.raffle"

    public static let emailSupport = "leonardo.santana.suporte@gmail.com"
    public static let formatoData = "dd/MM/yyyy HH:mm:ss"

    public static let proVersion = "proversion"
    public static let proVersion2 = "proversion2"
    public static let subscription = "subscription"

    public static let sharedPreferenceRateApp = "rate_app"
    public static let sharedPreferenceSendFcm = "send_fcm"
    public static let sharedPreferenceLastRequestPermissionNotification = "last_request_ask_notification"
    public static let sharedPreferencePurchaseProVersion = "purchase_pro_version"
    public static let sharedPreferenceOrderId = "order_id"
    public static let sharedPreferenceLastShowUpgrade = "last_show_upgrade"
    public static let sharedPreferenceLastSubscriptionCardShowTime = "last_subscription_card_show_time"
    public static let sharedPreferenceLastAppReviewTime = "last_app_review_time"
    public static let sharedPreferenceFirstAccessAppDate = "first_access_app_date"

    public static let sharedPreferenceShareDrawDate = "share_draw_date"
    public static let sharedPreferenceSharePixKey = "share_pix_key"
    public static let sharedPreferenceColorCardShare = "color_card_share"
    public static let sharedPreferenceSingleImageSize = "single_image_size"

    public static let sharedPreferenceShowBuyers = "show_buyers"
    public static let sharedPreferenceRemoveDrawAgain = "remove_draw_again"
    public static let sharedPreferenceDrawTime = "draw_time"
    public static let sharedPreferenceDescendingDraw = "descending_draw"
    public static let sharedPreferenceCountryCode = "country_code"
    public static let sharedPreferenceCountryPhoneCode = "country_phone_code"
    public static let sharedPreferenceSharePaid = "share_paid"
    public static let sharedPreferenceImagesPosition = "images_position"
    public static let sharedPreferenceMessageSend = "message_send"
    public static let sharedPreferenceMessageSendRaffle = "message_send_raffle"
    public static let sharedPreferenceShowDeleteAlert = "show_delete_alert"
    public static let sharedPreferenceShowMarkedTicketsAlert = "show_marked_tickets_alert"
    public static let maxMarkedTicketsWarning = 10

    public static let defaultShowBuyers = false
    public static let defaultRemoveDrawAgain = false
    public static let defaultDescendingDraw = true
    public static let defaultDrawTime = "10"

    public static let formatTicketsWithLeadingZero = "format_tickets_with_leading_zero"
    public static let defaultFormatTicketsWithLeadingZero = true

    public static let playStore = "playStore"
    public static let galaxyStore = "galaxyStore"
    public static let xiaomiStore = "xiaomiStore"

    public static let qtTimeRate = 400
    public static let qtTimeRateLow = 400
    public static let qtTimeRequestPermissionNotification = 24 * 60
    public static let qtTimeLastShowUpgrade = 15
    public static let maxRafflesWarning = 3

    public static let filterAll = 1
    public static let filterNotPaid = 2
    public static let filterPaid = 3
    public static let filterNotSold = 4
    public static let filterSold = 5
    public static let filterAnnotation = 6

    public static let update = 1
    public static let insert = 2
    public static let delete = 3

    public static let consentDate = "consent_date"
    public static let daysToAskConsentAgain = 365
    public static let defaultTicketNumber = 0
    public static let secondsToForceGoHome = 20
    public static let subscriptionCardIntervalMs: Int64 = 24 * 60 * 60 * 1000

    public static let quantityLimit = 1000
    public static let quantityTicketsForImage = 100

    public static let logged = true

    public static let emailInvalido = "email_invalido"
    public static let emailJaCadastrado = "email_ja_cadastrado"
    public static let emailJaUtilizado = "email_ja_utilizado"
    public static let emailNaoInformado = "email_nao_informado"
    public static let senhaNaoInformada = "senha_nao_informada"
    public static let emailNaoCadastrado = "email_nao_cadastrado"
    public static let usuarioBloqueado = "usuario_bloqueado"
    public static let senhaInvalida = "senha_invalida"
    public static let erroLogin = "erro_login"
    public static let ticketsJaReservados = "tickets_ja_reservados"
    public static let numeroJaCancelado = "numero_ja_cancelado"
    public static let unknownHostException = "unknown_host_exception"
    public static let emailObrigatorioMp = "email_obrigatorio_mp"
    public static let erroAoCriarPagamento = "erro_ao_criar_pagamento"
    public static let ticketsReservadosOnline = "tickets_reservados_online"
    public static let campanhaOnlineComTicketsReservados = "campanha_online_com_tickets_reservados"
    public static let ticketsComPagamentoPending = "tickets_com_pagamento_pendente"
    public static let campanhaNaoEncontrada = "campanha_nao_encontrada"
    public static let ticketsNaoAutorizados = "tickets_nao_autorizados"

    public static let countryBr = "BR"
    public static let countryCo = "CO"
    public static let esUs = "es-US"
    public static let esEs = "es-ES"
    public static let enUs = "en-US"
    public static let currencyXcg = "XCG"
    public static let ddiCuracao = "+599"

    public static let initToken = "Bearer"

    public static let waiting = 0
    public static let paid = 1
    public static let canceled = 99

    public static let stCamOffline = 0
    public static let stCamWaitingPayment = 1
    public static let stCamOnline = 10
    public static let stCamCancelled = 99

    public static let logFolderName = "SuperRifa/Log"

    public static let defaultNumerosEspostos = 1
    public static let defaultQtdMinReserva = 1
    public static let defaultQtdMaxReserva = 200
    public static let defaultShowRanking = 1
    public static let defaultEmailReserva = 1

    public static let createRaffle = 1
    public static let updateRaffle = 2
    public static let publishOnline = 3
    public static let createPayment = 4

    public static let totalImages = 4
    public static let tpPagAlteracaoCampanha = 2

    public static let monthlyPlan = "mensal"
    public static let semiannualPlan = "semestral"
    public static let annualPlan = "anual2"

    public static let newLargeNumberTickets = 100000
    public static let exposedNumbersLimit = 10000
    public static let secondsBetweenAds = 120

    public static let apiBaseUrl = "https://easyraffle-api.com.br/"
    public static let appName = "Raffle"
}

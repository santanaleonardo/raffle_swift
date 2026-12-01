import Foundation

public struct Raffle: Codable, Identifiable, Hashable {
    public var id: Int64 { localId > 0 ? localId : cdCam }

    public var localId: Int64
    public var cdCam: Int64
    public var name: String
    public var amountNumbers: Int
    public var drawDate: String?
    public var ticketPrice: Double
    public var formatTicketsWithLeadingZero: Bool
    public var marked: Int
    public var pixKey: String?
    public var zeroAsInitialNumber: Bool
    public var drawnNumbers: Int
    public var awards: [Award]
    public var tickets: [Ticket]
    public var buyers: [Buyer]
    public var winners: [Winner]
    public var sync: Bool
    public var token: String
    public var stCam: Int
    public var error: String?
    public var cdTrans: Int
    public var numerosExpostos: Bool
    public var description: String?
    public var local: String?
    public var qtdMinReserva: Int
    public var qtdMaxReserva: Int
    public var minExpiracao: Int?
    public var showRanking: Bool
    public var emailReserva: Bool
    public var countryCode: String?
    public var ddi: String?
    public var ddd: String?
    public var phoneNumber: String?
    public var qtdPagamentos: Int
    public var accessToken: String?
    public var cdUsu: Int64
    public var traceOn: Bool
    public var publicaOnline: Bool
    public var images: [ImageRaffle]
    public var payment: Payment?
    public var url: String?
    public var valorPublicacao: Double
    public var sellers: [Seller]
    public var cdUsuVend: Int64
    public var raffleNotFound: Int64
    public var currency: String?
    public var language: String?
    public var percentageCharged: String?
    public var maxAmountCharged: String?
    public var minAmountCharged: String?
    public var cdTar: Int64
    public var orderId: String?
    public var allowRepeatDraw: Bool

    enum CodingKeys: String, CodingKey {
        case localId = "local_id"
        case cdCam = "cd_cam"
        case name
        case amountNumbers = "amount_numbers"
        case drawDate = "draw_date"
        case ticketPrice = "ticket_price"
        case formatTicketsWithLeadingZero = "format_tickets_with_leading_zero"
        case marked
        case pixKey = "chave_pix"
        case zeroAsInitialNumber = "zero_as_initial_number"
        case drawnNumbers = "drawn_numbers"
        case awards = "premiacao"
        case tickets
        case buyers = "compradores"
        case winners = "ganhadores"
        case sync
        case token
        case stCam = "st_cam"
        case error
        case cdTrans = "cd_trans"
        case numerosExpostos = "numeros_expostos"
        case description
        case local = "local_sorteio"
        case qtdMinReserva = "qtd_min_reserva"
        case qtdMaxReserva = "qtd_max_reserva"
        case minExpiracao = "min_expiracao"
        case showRanking = "mostrar_ranking"
        case emailReserva = "email_reserva"
        case countryCode = "country_code"
        case ddi
        case ddd
        case phoneNumber = "phone_number"
        case qtdPagamentos = "qtd_pagamentos"
        case accessToken = "access_token"
        case cdUsu = "cd_usu"
        case traceOn = "trace_on"
        case publicaOnline = "publica_online"
        case images = "imagens"
        case payment = "pagamento"
        case url
        case valorPublicacao
        case sellers = "vendedores"
        case cdUsuVend = "cd_usu_vend"
        case raffleNotFound = "raffle_not_found"
        case currency
        case language
        case percentageCharged = "percentual"
        case maxAmountCharged = "valor_maximo"
        case minAmountCharged = "valor_minimo"
        case cdTar = "cd_tar"
        case orderId = "order_id"
        case allowRepeatDraw = "allow_repeat_draw"
    }

    public init(
        localId: Int64 = 0,
        cdCam: Int64 = 0,
        name: String = "",
        amountNumbers: Int = 0,
        drawDate: String? = "",
        ticketPrice: Double = 0.0,
        formatTicketsWithLeadingZero: Bool = true,
        marked: Int = 0,
        pixKey: String? = "",
        zeroAsInitialNumber: Bool = false,
        drawnNumbers: Int = 0,
        awards: [Award] = [],
        tickets: [Ticket] = [],
        buyers: [Buyer] = [],
        winners: [Winner] = [],
        sync: Bool = false,
        token: String = "",
        stCam: Int = 0,
        error: String? = nil,
        cdTrans: Int = 0,
        numerosExpostos: Bool = true,
        description: String? = nil,
        local: String? = nil,
        qtdMinReserva: Int = 1,
        qtdMaxReserva: Int = 100,
        minExpiracao: Int? = nil,
        showRanking: Bool = true,
        emailReserva: Bool = true,
        countryCode: String? = nil,
        ddi: String? = nil,
        ddd: String? = nil,
        phoneNumber: String? = nil,
        qtdPagamentos: Int = 0,
        accessToken: String? = "",
        cdUsu: Int64 = 0,
        traceOn: Bool = false,
        publicaOnline: Bool = false,
        images: [ImageRaffle] = [],
        payment: Payment? = nil,
        url: String? = nil,
        valorPublicacao: Double = 0.0,
        sellers: [Seller] = [],
        cdUsuVend: Int64 = 0,
        raffleNotFound: Int64 = 0,
        currency: String? = nil,
        language: String? = nil,
        percentageCharged: String? = nil,
        maxAmountCharged: String? = nil,
        minAmountCharged: String? = nil,
        cdTar: Int64 = 0,
        orderId: String? = nil,
        allowRepeatDraw: Bool = false
    ) {
        self.localId = localId
        self.cdCam = cdCam
        self.name = name
        self.amountNumbers = amountNumbers
        self.drawDate = drawDate
        self.ticketPrice = ticketPrice
        self.formatTicketsWithLeadingZero = formatTicketsWithLeadingZero
        self.marked = marked
        self.pixKey = pixKey
        self.zeroAsInitialNumber = zeroAsInitialNumber
        self.drawnNumbers = drawnNumbers
        self.awards = awards
        self.tickets = tickets
        self.buyers = buyers
        self.winners = winners
        self.sync = sync
        self.token = token
        self.stCam = stCam
        self.error = error
        self.cdTrans = cdTrans
        self.numerosExpostos = numerosExpostos
        self.description = description
        self.local = local
        self.qtdMinReserva = qtdMinReserva
        self.qtdMaxReserva = qtdMaxReserva
        self.minExpiracao = minExpiracao
        self.showRanking = showRanking
        self.emailReserva = emailReserva
        self.countryCode = countryCode
        self.ddi = ddi
        self.ddd = ddd
        self.phoneNumber = phoneNumber
        self.qtdPagamentos = qtdPagamentos
        self.accessToken = accessToken
        self.cdUsu = cdUsu
        self.traceOn = traceOn
        self.publicaOnline = publicaOnline
        self.images = images
        self.payment = payment
        self.url = url
        self.valorPublicacao = valorPublicacao
        self.sellers = sellers
        self.cdUsuVend = cdUsuVend
        self.raffleNotFound = raffleNotFound
        self.currency = currency
        self.language = language
        self.percentageCharged = percentageCharged
        self.maxAmountCharged = maxAmountCharged
        self.minAmountCharged = minAmountCharged
        self.cdTar = cdTar
        self.orderId = orderId
        self.allowRepeatDraw = allowRepeatDraw
    }

    public func formatTicketPrice(count: Int = 1, value: Double = 0.0) -> String {
        let val = value > 0 ? value : (ticketPrice * Double(count))
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        if currency == "XCG" {
            formatter.currencySymbol = "XCG "
        }
        return formatter.string(from: NSNumber(value: val)) ?? String(format: "%.2f", val)
    }

    public func getCurrencySymbol() -> String {
        return currency ?? "$"
    }
}

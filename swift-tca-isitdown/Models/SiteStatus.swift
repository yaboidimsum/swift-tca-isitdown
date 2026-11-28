//
//  SiteStatus.swift
//  swift-tca-isitdown
//
//  Created by Dimas Prihady Setyawan on 08/10/26.
//

enum SiteStatus: Equatable, Sendable {
    case idle
    case checking
    case online(statusCode: Int)
    case offline(message: String)
}

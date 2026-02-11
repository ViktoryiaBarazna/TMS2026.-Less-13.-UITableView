//
//  FilmCell.swift
//  Less 13. UITable HomeWork
//
//  Created by Виктория Дисбаланс on 11.02.26.
//

import UIKit

class FilmCell: UITableViewCell {
    
    // MARK: Properties
    static var reuseIdentifier: String {
        return String(describing: self)
    }
    
    // MARK: - Subviews
    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let genreLabel = UILabel()
    private let yearLabel = UILabel()
    private let countryLabel = UILabel()
    private let durationLabel = UILabel()
    private let filmDescription = UILabel()
    private let ratingLabel = UILabel()
    private let goodQualityIndicator = UIView()
    private let starsStackView = UIStackView()
    private var starImageViews: [UIImageView] = []
    private let favoriteImageView = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupStarViews()
        setupSubViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Метод для создания звезд рейтинга фильма
    private func setupStarViews() {
        starImageViews = (0..<5).map { _ in
            let imageView = UIImageView()
            imageView.contentMode = .scaleAspectFit
            imageView.tintColor = .systemGray4
            imageView.translatesAutoresizingMaskIntoConstraints = false
            imageView.widthAnchor.constraint(equalToConstant: 16).isActive = true
            imageView.heightAnchor.constraint(equalToConstant: 16).isActive = true
            return imageView
        }
    }
    
    // Метод для переиспользования
    override func prepareForReuse() {
        super.prepareForReuse()
        nameLabel.text = nil
        genreLabel.text = nil
        yearLabel.text = nil
        countryLabel.text = nil
        durationLabel.text = nil
        filmDescription.text = nil
        ratingLabel.text = nil
        goodQualityIndicator.isHidden = true
        avatarImageView.image = nil
        favoriteImageView.image = nil
        starImageViews.forEach { $0.image = UIImage(systemName: "star") }
    }
    
    // Настройка subViews
    private func setupSubViews() {
        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        avatarImageView.contentMode = .scaleAspectFill
        avatarImageView.clipsToBounds = true
        avatarImageView.backgroundColor = .systemGray5
        avatarImageView.layer.cornerRadius = 8
        
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.font = .systemFont(ofSize: 18, weight: .bold)
        nameLabel.numberOfLines = 2
        
        genreLabel.translatesAutoresizingMaskIntoConstraints = false
        genreLabel.font = .systemFont(ofSize: 14)
        genreLabel.textColor = .secondaryLabel
        
        yearLabel.translatesAutoresizingMaskIntoConstraints = false
        yearLabel.font = .systemFont(ofSize: 14)
        yearLabel.textColor = .secondaryLabel
        
        countryLabel.translatesAutoresizingMaskIntoConstraints = false
        countryLabel.font = .systemFont(ofSize: 14)
        countryLabel.textColor = .secondaryLabel
        
        durationLabel.translatesAutoresizingMaskIntoConstraints = false
        durationLabel.font = .systemFont(ofSize: 14)
        durationLabel.textColor = .secondaryLabel
        
        filmDescription.translatesAutoresizingMaskIntoConstraints = false
        filmDescription.font = .systemFont(ofSize: 14)
        filmDescription.textColor = .secondaryLabel
        filmDescription.numberOfLines = 2
        
        ratingLabel.translatesAutoresizingMaskIntoConstraints = false
        ratingLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        
        goodQualityIndicator.translatesAutoresizingMaskIntoConstraints = false
        goodQualityIndicator.backgroundColor = .systemGreen
        goodQualityIndicator.layer.cornerRadius = 4
        goodQualityIndicator.isHidden = true
        
        starsStackView.translatesAutoresizingMaskIntoConstraints = false
        starsStackView.axis = .horizontal
        starsStackView.spacing = 2
        starsStackView.distribution = .fill
        starImageViews.forEach { starsStackView.addArrangedSubview($0) }
        
        favoriteImageView.translatesAutoresizingMaskIntoConstraints = false
        favoriteImageView.contentMode = .scaleAspectFit
        favoriteImageView.tintColor = .systemRed
        
        [avatarImageView, nameLabel, genreLabel, yearLabel,
         countryLabel, durationLabel, filmDescription,
         ratingLabel, starsStackView, favoriteImageView].forEach {
            contentView.addSubview($0)
        }
        
        avatarImageView.addSubview(goodQualityIndicator)
    }
    
    // Метод для настройки констрейнтов
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            avatarImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            avatarImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            avatarImageView.heightAnchor.constraint(equalToConstant: 150),
            avatarImageView.widthAnchor.constraint(equalToConstant: 80),
            
            goodQualityIndicator.heightAnchor.constraint(equalToConstant: 10),
            goodQualityIndicator.widthAnchor.constraint(equalToConstant: 10),
            goodQualityIndicator.bottomAnchor.constraint(equalTo: avatarImageView.bottomAnchor, constant: -6),
            goodQualityIndicator.trailingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: -6),
            
            favoriteImageView.centerYAnchor.constraint(equalTo: nameLabel.centerYAnchor),
            favoriteImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            favoriteImageView.widthAnchor.constraint(equalToConstant: 20),
            favoriteImageView.heightAnchor.constraint(equalToConstant: 20),
            
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            nameLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: favoriteImageView.leadingAnchor, constant: -8),
            
            genreLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            genreLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            genreLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            
            yearLabel.topAnchor.constraint(equalTo: genreLabel.bottomAnchor, constant: 4),
            yearLabel.leadingAnchor.constraint(equalTo: genreLabel.leadingAnchor),
            yearLabel.trailingAnchor.constraint(equalTo: genreLabel.trailingAnchor),
            
            countryLabel.topAnchor.constraint(equalTo: yearLabel.bottomAnchor, constant: 4),
            countryLabel.leadingAnchor.constraint(equalTo: yearLabel.leadingAnchor),
            countryLabel.trailingAnchor.constraint(equalTo: yearLabel.trailingAnchor),
            
            durationLabel.topAnchor.constraint(equalTo: countryLabel.bottomAnchor, constant: 4),
            durationLabel.leadingAnchor.constraint(equalTo: countryLabel.leadingAnchor),
            durationLabel.trailingAnchor.constraint(equalTo: countryLabel.trailingAnchor),
            
            filmDescription.topAnchor.constraint(equalTo: durationLabel.bottomAnchor, constant: 4),
            filmDescription.leadingAnchor.constraint(equalTo: durationLabel.leadingAnchor),
            filmDescription.trailingAnchor.constraint(equalTo: durationLabel.trailingAnchor),
            
            starsStackView.topAnchor.constraint(equalTo: filmDescription.bottomAnchor, constant: 8),
            starsStackView.leadingAnchor.constraint(equalTo: filmDescription.leadingAnchor),
            starsStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            
            ratingLabel.leadingAnchor.constraint(equalTo: starsStackView.trailingAnchor, constant: 6),
            ratingLabel.centerYAnchor.constraint(equalTo: starsStackView.centerYAnchor),
            ratingLabel.trailingAnchor.constraint(lessThanOrEqualTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    // Конфигурация ячейки
    func configure(with model: FilmCellModel) {
        if let imageName = model.imageName {
            avatarImageView.image = UIImage(named: imageName)
        } else if let systemImageName = model.systemImageName {
            avatarImageView.image = UIImage(systemName: systemImageName)
        }
        
        nameLabel.text = model.name
        genreLabel.text = "Genre: \(model.genre)"
        yearLabel.text = "Year: \(model.year)"
        countryLabel.text = "Country: \(model.country)"
        filmDescription.text = "Description: \(model.description)"
        durationLabel.text = "Duration: \(model.duration) min."
        ratingLabel.text = model.rating
        goodQualityIndicator.isHidden = !model.isGoodQuality
        favoriteImageView.image = model.isFavorite ? UIImage(systemName: "heart.fill") : nil
        
        updateStars(rating: model.rating)
    }
    
    // Метод для отображения звезд в зависимости от рейтинга
    private func updateStars(rating: String) {
        
            guard let stars = Double(rating).map({ $0 / 2 }) else { return }
            
            starImageViews.enumerated().forEach { index, view in
                let filled = stars - Double(index)
                let (symbol, color): (String, UIColor)
                if filled >= 0.75 {
                    (symbol, color) = ("star.fill", .systemYellow)
                } else if filled >= 0.25 {
                    (symbol, color) = ("star.leadinghalf.filled", .systemYellow)
                } else {
                    (symbol, color) = ("star", .systemGray4)
                }
                view.image = UIImage(systemName: symbol)
                view.tintColor = color
            }
        }
}

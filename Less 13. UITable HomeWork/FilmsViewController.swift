//
//  FilmsViewController.swift
//  Less 13. UITable HomeWork
//
//  Created by Виктория Дисбаланс on 11.02.26.
//

import UIKit

class FilmsViewController: UIViewController {
    
    // MARK: - Properties
    private var groups = [
        FilmGroups(groupName: "Films", films: [
            FilmCellModel(
                imageName: "saw_poster",
                systemImageName: "film",
                name: "Saw",
                genre: "Horror",
                year: "2004",
                country: "USA",
                duration: "90",
                description: "Waking up in a bathroom, two men, Adam and Dr. Lawrence Gordon, discover they have been captured by the infamous man known as Jigsaw. The men must escape before time runs out, otherwise, they will face the deadly consequences.",
                rating: "7.6",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "texas_chainsaw_poster",
                systemImageName: "film",
                name: "The Texas Chainsaw Massacre",
                genre: "Horror",
                year: "2003",
                country: "USA",
                duration: "80",
                description: "After picking up a traumatized young hitchhiker, five friends find themselves stalked and hunted by a deformed chainsaw-wielding loon and his family of equally psychopathic killers.",
                rating: "7.2",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "shining_poster",
                systemImageName: "film",
                name: "The Shining",
                genre: "Horror",
                year: "1980",
                country: "USA, United Kingdom",
                duration: "120",
                description: "A family heads to an isolated hotel for the winter, where a sinister presence influences the father into violence. At the same time, his psychic son sees horrifying forebodings from both the past and the future.",
                rating: "8.4",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "silent_hill_poster",
                systemImageName: "film",
                name: "Return to Silent Hill",
                genre: "Horror",
                year: "2026",
                country: "USA, France, Germany",
                duration: "89",
                description: "When a man receives a mysterious letter from his lost love, he is drawn to Silent Hill, a once familiar town now consumed by darkness.",
                rating: "4.2",
                isGoodQuality: false
            )
        ]),
        FilmGroups(groupName: "Series", films: [
            FilmCellModel(
                imageName: "walking_dead_poster",
                systemImageName: "film",
                name: "The Walking Dead",
                genre: "Horror",
                year: "2010",
                country: "USA",
                duration: "45",
                description: "Sheriff Deputy Rick Grimes wakes up from a coma to learn the world is in ruins and must lead a group of survivors to stay alive.",
                rating: "8.1",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "from_poster",
                systemImageName: "film",
                name: "From",
                genre: "Horror",
                year: "2022",
                country: "USA",
                duration: "50",
                description: "Unravel the mystery of a city in middle U.S.A. that imprisons everyone who enters. As the residents struggle to maintain a sense of normality and seek a way out, they must also survive the threats of the surrounding forest.",
                rating: "7.8",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "beauty_poster",
                systemImageName: "film",
                name: "The Beauty",
                genre: "Horror",
                year: "2026",
                country: "USA, Italy, France",
                duration: "35",
                description: "Partners Drew Foster and Kara Vaughn investigate The Beauty STD causing aesthetic effects but proving lethal, evading corrupt officials and a mercenary targeting them amidst a suspected government conspiracy.",
                rating: "8.4",
                isGoodQuality: false
            ),
            FilmCellModel(
                imageName: "ahs_poster",
                systemImageName: "film",
                name: "American Horror Story",
                genre: "Horror",
                year: "2011",
                country: "USA",
                duration: "54",
                description: "An anthology horror drama series centering on different characters and locations, showcasing different aspects of horror. Created and produced by Ryan Murphy and Brad Falchuk.",
                rating: "7.9",
                isGoodQuality: false
            )
        ]),
        FilmGroups(groupName: "Cartoons", films: [
            FilmCellModel(
                imageName: "monsters_poster",
                systemImageName: "film",
                name: "Monsters, Inc.",
                genre: "Comedy",
                year: "2001",
                country: "USA",
                duration: "78",
                description: "In order to power the city, monsters have to scare children so that they scream. However, the children are toxic to the monsters, and after a child gets through, two monsters realize things may not be what they think.",
                rating: "8.1",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "nightmare_poster",
                systemImageName: "film",
                name: "The Nightmare Before Christmas",
                genre: "Comedy",
                year: "1993",
                country: "USA",
                duration: "65",
                description: "A concert presentation of the Tim Burton/Danny Elfman classic animated film, as interpreted by some of Broadway's ghoulishly talented artists. The proceeds collected will benefit The Actors Fund and Lymphoma Research Foundation.",
                rating: "7.9",
                isGoodQuality: true
            ),
            FilmCellModel(
                imageName: "despicable_me_poster",
                systemImageName: "film",
                name: "Despicable Me 5",
                genre: "Comedy",
                year: "2026",
                country: "USA, Japan, France",
                duration: "90",
                description: "Gru, a criminal mastermind, adopts three orphans as pawns to carry out the biggest heist in history. His life takes an unexpected turn when the little girls see the evildoer as their potential father.",
                rating: "8.4",
                isGoodQuality: false
            ),
            FilmCellModel(
                imageName: "minion_scouts_poster",
                systemImageName: "film",
                name: "Minion Scouts",
                genre: "Comedy",
                year: "2019",
                country: "USA",
                duration: "40",
                description: "When Margo, Agnes and Edith return from Badger Scout camp, three of the Minions are entranced by the girls' merit badges. Their own attempt at scout camp results in attracting a bear, eating poison berries and eventually blowing up a dam, creating a massive flood. But, when they arrive back home, the girls share their badges, encouraging the rest of the Minions to try their hand at scouting.",
                rating: "6.8",
                isGoodQuality: true
            )
        ])
    ]
    
    // MARK: - Subviews
    private let tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubViews()
        setupConstraints()
    }
    
    // MARK: - Lifecycles
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
        title = "Movies & Series"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    // Настройка subViews
    private func setupSubViews() {
            tableView.translatesAutoresizingMaskIntoConstraints = false
            tableView.dataSource = self
            tableView.delegate = self

            tableView.register(FilmCell.self, forCellReuseIdentifier: FilmCell.reuseIdentifier)
            tableView.separatorStyle = .singleLine
            
            tableView.rowHeight = UITableView.automaticDimension
            tableView.estimatedRowHeight = 200
            
            view.addSubview(tableView)
    }
    
    // Настройка констрейнтов
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    // Настройка заголовка секции
    private func makeHeader(for section: Int) -> UIView {
        let headerView = UIView()
        headerView.backgroundColor = .systemGray6
        
        let label = UILabel()
        label.text = groups[section].groupName
        label.font = .systemFont(ofSize: 30, weight: .semibold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            label.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 8),
            label.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -8)
        ])
        
        return headerView
    }
}

extension FilmsViewController: UITableViewDataSource {
    // Метод определения количества секций
    func numberOfSections(in tableView: UITableView) -> Int {
        groups.count
    }
    
    // Метод определения количества ячеек
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        groups[section].films.count
    }
    
    // Метод для переиспользования ячеек
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: FilmCell.reuseIdentifier, for: indexPath) as? FilmCell else {
            return UITableViewCell()
        }
        cell.configure(with: groups[indexPath.section].films[indexPath.row])
        return cell
    }
}

extension FilmsViewController: UITableViewDelegate {
    // Настройка заголовка секции
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        makeHeader(for: section)
    }
    
    // Настройка высоты заголовка
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
    
    // Метод обработки нажатия
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let film = groups[indexPath.section].films[indexPath.row]
        let alert = UIAlertController(
            title: "\(film.name) (\(film.year))",
            message: film.description,
            preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    // Метод для добавления в избранное по свайпу
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let film = groups[indexPath.section].films[indexPath.row]
        let favoriteAction = UIContextualAction(style: .normal, title: nil) { [weak self] (_, _, completion) in
            guard let self = self else { return }
            var updatedFilm = film
            updatedFilm.isFavorite.toggle()
            self.groups[indexPath.section].films[indexPath.row] = updatedFilm
            tableView.reloadRows(at: [indexPath], with: .automatic)
            completion(true)
        }
        favoriteAction.image = UIImage(systemName: film.isFavorite ? "heart.slash" : "heart")
        favoriteAction.backgroundColor = film.isFavorite ? .systemGray : .systemRed
        let configuration = UISwipeActionsConfiguration(actions: [favoriteAction])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }
}

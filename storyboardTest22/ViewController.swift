//
//  ViewController.swift
//  storyboardTest22
//
//  Created by Baytik  on 10/8/25.
//

import UIKit


class ViewController: UIViewController {
    @IBOutlet weak var animationView: UIView!
    @IBOutlet weak var buttonView: UIView!
    @IBOutlet weak var featureListView: UIView!
    
    @IBOutlet weak var featuresContainerHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var animationViewTopConstraint: NSLayoutConstraint!
    
    private var featuresList: FeaturesListView!
    
    let collapsedHeight: CGFloat = 80  // 2 строки по 40
    let expandedHeight: CGFloat = 160  // 4 строки по 40

    override func viewDidLoad() {
           super.viewDidLoad()

           featuresList = FeaturesListView()
           featuresList.translatesAutoresizingMaskIntoConstraints = false
           featureListView.addSubview(featuresList)
           
           NSLayoutConstraint.activate([
               featuresList.topAnchor.constraint(equalTo: featureListView.topAnchor),
               featuresList.leadingAnchor.constraint(equalTo: featureListView.leadingAnchor),
               featuresList.trailingAnchor.constraint(equalTo: featureListView.trailingAnchor),
               featuresList.bottomAnchor.constraint(equalTo: featureListView.bottomAnchor)
           ])
           
           featuresList.onToggle = { [weak self] expanded in
               guard let self = self else { return }
               
               // Изменяем высоту контейнера featureListView (растягиваем вверх)
               self.featuresContainerHeightConstraint.constant = expanded ? self.expandedHeight : self.collapsedHeight
               
               // Сдвигаем animationView вверх, уменьшая верхний отступ
               self.animationViewTopConstraint.constant = expanded ? 20 : 100
               self.view.layoutIfNeeded()
           }
           
           // Начальное состояние - свернутое
           featuresContainerHeightConstraint.constant = collapsedHeight
           animationViewTopConstraint.constant = 100
       }}


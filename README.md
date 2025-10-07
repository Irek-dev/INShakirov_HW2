Question: What issues prevent us from using storyboards in real projects?
Answer: 1)Сложно работать в команде, много экранов в одном файле, сложнее поддерживать

Question: What does the code on lines 25 and 29 do?
Answer: 25) title.translatesAutoresizingMaskIntoConstraints = false
Эта строчка говорит Auto Layout, что мы будем управлять констрейнтами вручную. Если поставить "true", система будет конвертировать "autoresizingMask" в констрейнты, что конфликтует с нашими явными констрейнтами.
29)view.addSubview(title) 
Эта строчка добавляет title в подчинение view. Без этой строчки title не будет виден на экране 

Question: What is a safe area layout guide?
Answer: Это область экрана, свободная от системных элементов для безопасного размещения UI-элементов.

Question: What is [weak self] on line 23 and why it is important?
Answer: Weak self — это способ предотвратить утечку памяти при работе с замыканиями. Когда мы передаём self в замыкание, используем слабую ссылку, чтобы избежать циклических зависимостей между объектами.

Question: What does clipsToBounds mean?
Answer: clipsToBounds — свойство, которое определяет, будет ли контент view обрезаться по его границам. При значении true всё, что выходит за пределы view, скрывается.

Question: What is the valueChanged type? What is Void and what is Double?
Answer: valueChanged - замыкание. Void - тип того что возвращает, Double - тип того что принимает

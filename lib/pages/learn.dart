import 'package:authentic/Widget/article.dart';
import 'package:flutter/material.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:authentic/methode/DbServices.dart';


class Learn extends StatefulWidget {
  const Learn({super.key});

  @override
  State<Learn> createState() => _LearnState();
}

class _LearnState extends State<Learn> {
  final ArticleService _articleService = ArticleService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Learn',
            style: TextStyle(color: Color(0xFF4C6C49)),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF4C6C49),
        onPressed: () => _showAddArticleDialog(context),
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: StreamBuilder<List<Article>>(
        stream: _articleService.getArticlesStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final articles = snapshot.data ?? [];

          return ListView.builder(
            padding: EdgeInsets.all(10),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return _buildArticleCard(article, context);
            },
          );
        },
      ),
    );
  }
  Widget _buildArticleCard(Article article, BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      height: ScreenUtils.screenHeight(context) * 0.4,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Color(0xFF4C6C49))
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.library_books_outlined, color: Color(0xFF4C6C49)),
                    SizedBox(width: 8),
                    Text(
                        article.title,
                        style: TextStyle(
                            fontSize: 20,
                            color: Color(0xFFFFFFFF)
                        )
                    )
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.account_circle_outlined, color: Color(0xFF4C6C49)),
                    SizedBox(width: 8),
                    Text(
                        article.author,
                        style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFFFFFFFF)
                        )
                    )
                  ],
                )
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Color(0xFF4C6C49))
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/article/jk.jpeg', // Image locale fixe
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _showAddArticleDialog(BuildContext context) {
    final titleController = TextEditingController();
    final authorController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ajouter un nouvel article'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: 'Titre'),
              ),
              TextField(
                controller: authorController,
                decoration: InputDecoration(labelText: 'Auteur'),
              ),
              TextField(
                controller: contentController,
                decoration: InputDecoration(labelText: 'Contenu'),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF4C6C49),
            ),
            onPressed: () async {
              final newArticle = Article(
                title: titleController.text,
                author: authorController.text,
                content: contentController.text,
              );

              await _articleService.addArticle(newArticle);
              Navigator.pop(context);
            },
            child: Text('Ajouter', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
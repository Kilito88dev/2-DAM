import java.lang.annotation.ElementType;
import java.security.AlgorithmConstraints;
import java.util.ArrayList;
import java.util.List;

import org.bson.Document;
import org.bson.conversions.Bson;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoCursor;
import com.mongodb.client.MongoDatabase;
import com.mongodb.client.model.Filters;

public class Biblioteca_insert_update {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

		// Coleccion de tipo MongoCursos en las que guardas los documentos Bson de la
		// colección libros
		MongoCursor<Document> cursor_libros = null;
		MongoCursor<Document> cursor_prestamo = null;

		Document libro = null;
		Document autor = null;

		// variables para los filtros. Vamos machacando todo el rato la variable
		Bson bsonFilter = null;

		// conectamos a la BD
		MongoClient mongoCliente = MongoClients.create();

		// conectamos a la Biblioteca (es una base de datos)
		MongoDatabase baseDatos = mongoCliente.getDatabase("Biblioteca");
		MongoCollection col_libros = baseDatos.getCollection("Libros");

		// para el ejercicio 6, cargar los prestamos
		MongoCollection col_prestamos = baseDatos.getCollection("Prestamos");

		MongoCollection col_socios = baseDatos.getCollection("Socios");

		try {
			cursor_libros = col_libros.find().iterator();

			// Recorrer la coleccion de libros y obtener su contenido
			while (cursor_libros.hasNext()) {

				// Aqui sacamos completamente el Json

				// System.out.println(cursor_libros.next().toJson());
				// Listar SOLO los libros
				System.out.println(cursor_libros.next().get("titulo"));

			}

			// obtener el primer libro de la coleccion

			System.out.println("-----------------");
			libro = (Document) col_libros.find().first();
			System.out.println("El Primer libro" + libro.toJson());

			// Obtener del primer libro el ISBN
			System.out.println(" Obtener del primer libro el ISBN");
			System.out.println(libro.get("isbn"));

			// Obtener del primer libro el nombre del autor
			System.out.println("Obtener del primer libro el autor");
			autor = (Document) libro.get("autor");
			System.out.println("El autor del primer libro es: " + autor.get("nombre"));

			
			 //Ejemplo que añade un libro a la base de Datos Isbn = 12345 titulo=El dia de
			 //la trilla nombre del autor Rebecca Yarros editorial Planeta año publicacion
			 //2026 paginas 900 genero juvenil, fantasia, aventura
			 

			List<String> generos = new ArrayList<String>();
			generos.add("aventura");
			generos.add("fantasía");
			generos.add("juvenil");

			libro = new Document("isbn", "12345").append("titulo", "El dia de la trilla").append("autor",
					new Document("nombre", "Rebecca").append("apellido", "Yarros").append("genero", "generos")
							.append("año_publicacion", 2026).append("paginas", 900));

			// col_libros.insertOne(libro);
			 //filtros
			 
			 //mostrar los libros, en este caso, solo el titulo (documento Libros de año de publicacion mayor 2000)
			bsonFilter = Filters.gte("año_publicacion", 2000);
			cursor_libros = col_libros.find(bsonFilter).iterator();

			while (cursor_libros.hasNext()) {
				System.out.println("libros publicados >2000 " + cursor_libros.next().get("titulo"));
			}

			// mostrar los libros que esten entre el 2000 y el 2020
			bsonFilter = Filters.and(Filters.gt("año_publicacion", 2000), Filters.lt("año_publicacion", 2020));
			cursor_libros = col_libros.find(bsonFilter).iterator();

			while (cursor_libros.hasNext()) {
				System.out.println(" Libros publicados entre 2000 y 2020 " + cursor_libros.next().get("titulo"));
			}

			// 5. Buscar el libro con titulo "El Quijote" (clase)
			 
			 
			
			// 6. Buscar el préstamo con dos libros (clase)
			bsonFilter = Filters.size("libro", 2);

			cursor_prestamo = col_prestamos.find(bsonFilter).iterator();

			while (cursor_prestamo.hasNext()) {
				System.out.println("Prestamos con 2 Libtos" + cursor_prestamo.next().toJson());
			}

			// 7. Buscar título de libros de autor que se apellida Follet (clase)
			bsonFilter = Filters.eq("autor.apellido", "Follet");

			cursor_libros = col_libros.find(bsonFilter).iterator();

			while (cursor_libros.hasNext()) {
				System.out.println("Prestamos con 2 Libtos" + cursor_libros.next().toJson());
			}

			// 8. En prestamos buscar el documentos del préstamos del libro con ISBN 446854
			// (clase)
			bsonFilter = Filters.eq("libro.isbn", "446854");

			cursor_prestamo = col_libros.find(bsonFilter).iterator();

			// este while solo es para ver los libros que han sido prestados
			while (cursor_prestamo.hasNext()) {
				System.out.println("Ejercicio 8");
				System.out.println("Los libros con un ISBN es 446854" + cursor_prestamo.next().toJson());
			}
			
			// Si el titulo ha sido prestado mostrar su titulo
			// si el cursosr_prestamo tiene registros
			if (cursor_prestamo != null) {
				bsonFilter = Filters.eq("isbn", "446854");

				cursor_libros = col_libros.find(bsonFilter).iterator();

				while (cursor_libros.hasNext()) {
					System.out.println("titulo de los libros 446854" + cursor_libros.next().get("titulo"));
				}
			}

			// Ejemlo
			// 9. Buscar el nombre de los socios que han tenido prestado 456779 (clase) El ejercicio anterior es el previo al 9
			Document socio = null;
			bsonFilter = Filters.eq("libro.isbn", "456779");

			cursor_prestamo = col_socios.find(bsonFilter).iterator();

			while (cursor_prestamo.hasNext()) {
				
			}
			
			
			
			

			
			 
			// 10. Buscar libros con año mayor que 2000 Y de más de 500 páginas  
			  
			 
			// 11. Buscar libros editados entre 2010 y 2020 
			 
			 
			// 12. Buscar los libros de la editorial Debolsillo 
			 
			 
			// 13. Mostra el nombre del socio 2 
			 
			 
			// 14. Buscar los libros (título,nombre autor) que sean de autores de nacionalidad americana o de la editorial planeta 
			 
			 
			// 15. Mostrar la fecha de préstamo del libro prestado al socio num_socio 1 
			 
			 
			// 16. Buscar libros editats entre 1990 y 2000 
			
			 
			// 17. Mostrar el título de los libros escritos por Isaac Asimov 
			
			 
			// 18. Mostrar el nombre de los socios que se ha llevado prestado el libro de título «El Quijote» 
			
			 
			// 19. Mostrar el título de los libros que tiene prestados el socio con nombre «Javier García»
			
			 
			// 20. Mostrar el título y el autor de los libros de la editorial· «planeta» ordenados por año de edición 
			 
			// 21. Mostrar el título y la editorial (proyección) de los libros ordenados por número de páginas.
			 
			 // 22. Mostrar el título de los libros que tienen algún préstamo
			
			//Actualizar el isbn 546779 añadir el campo páginas 1200
			bsonFilter= Filters.eq("isbn","456779");
			col_libros.updateOne(bsonFilter,
					new Document("$set", new Document("páginas",1200)));
			
			bsonFilter= Filters.eq("isbn","12345");
			col_libros.updateMany(bsonFilter,
					new Document("$set", new Document("páginas",1200)));
			
			
			
			
			
		} catch (Exception e) {

			// imprime donde hay un error
			e.printStackTrace();
		}
	}

}

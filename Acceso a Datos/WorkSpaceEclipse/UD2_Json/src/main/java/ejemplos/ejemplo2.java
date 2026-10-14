package ejemplos;

import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import org.json.simple.parser.ParseException;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

public class ejemplo2 {

	public static void main(String[] args) {
		
		// cargamos nuestro archivo Json en memoria
		JSONParser parser = new JSONParser();
		JSONArray jsonArrayPg, jsonArrayRs = null;
		JSONObject jsobj = null;
		
		try {
			JSONObject jobj = (JSONObject) parser.parse(new FileReader("Ficheros/test2.json"));
			
			System.out.println(jobj.get("id"));
			System.out.println("Clase: " + jobj.get("pages").getClass().getName());
			
			// obtengo el JsonArray del todos los documentos pagina
			jsonArrayPg = (JSONArray) jobj.get("pages");
			
			// Recorrer el array de páginas (hemos eliminado la línea que buscaba "messages")
			for(Object pg : jsonArrayPg) {
				jsobj = (JSONObject) pg;
				
				// OJO: Comprueba si tu JSON tiene "pageurl" o "pageUrl" y usa el correcto en ambas líneas
				System.out.println("url: " + jsobj.get("pageUrl")); 
				
				// obtener los number SOLO de la url http://www.example0.com
				if(jsobj.get("pageUrl") != null && jsobj.get("pageUrl").equals("http://www.example0.com")) {
					jsonArrayRs = (JSONArray) jsobj.get("results");
					for (Object url : jsonArrayRs) {
						// Usamos una variable temporal diferente para no sobrescribir la de página
						JSONObject jsobjResult = (JSONObject) url; 
						System.out.println("number: " + jsobjResult.get("number"));
					}
				}
			}
			
		} catch (FileNotFoundException e) {
			e.printStackTrace();
		} catch (IOException e) {
			e.printStackTrace();
		} catch (ParseException e) {
			e.printStackTrace();
		}
	}
}
package ejemplos;

import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import org.json.simple.parser.ParseException;
import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;


public class ejemplo1 {

	public static void main(String[] args) {
		
		//cargamos nuestro archivo Json en memoria
		JSONParser parser=new JSONParser();
		
		//cargamos el array de los mensajes
		JSONArray msgs;
		
		try {
			JSONObject obj=(JSONObject) parser.parse(new FileReader("Ficheros/test.json"));
			
		//Vamos a estraer el campo nombre y edad del JSon 
			String v_nom=(String) obj.get("name");
			Long v_age=(Long) obj.get("age");
			
		//Vamos a imprimir los valores por pantalla
			System.out.println(v_nom + " " + v_age);
			
		//Cuando tenemos la array de los mensajes se hace asi
			msgs=(JSONArray) obj.get("messages");
			for(Object msg:msgs) {
				System.out.println("Mensaje: "+msg);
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

package PSP;

public class Mihilo extends Thread{
	
	private int condicion;
	
	public Mihilo(int condicion) {
		this.condicion = condicion;
	}
	
	private void hola() {
		for (int i=0;i<3;i++) {
			siso("Hola");
		}
	}
	
	private void adios() {
	
		
	@Override
	public void run() {
		if (condicion==1) {
			hola();
		} else {
			adios();
			}
	}
}

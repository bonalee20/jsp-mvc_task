package com.app.exception;

public class PostNotFoundExecption extends RuntimeException{
	public PostNotFoundExecption() {;}
	

	public PostNotFoundExecption(String message) {
		super(message);
	}
}

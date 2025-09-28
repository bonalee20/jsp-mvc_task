package com.app.post.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.app.Action;
import com.app.Result;
import com.app.dao.PostDAO;
import com.app.vo.PostVO;

public class PostWriteOkController implements Action {

	@Override
	public Result execute(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
		Result result = new Result();
		// 등록 완료 버튼 후 받은 것들
		// postTitle, postContent
		PostDAO postDAO = new PostDAO();
		PostVO postVO = new PostVO();
		
		postVO.setPostTitle(req.getParameter("postTitle"));
		postVO.setPostContent(req.getParameter("postContent"));
		postDAO.insert(postVO);
		
		result.setRedirect(true);
		result.setPath("list.post");
		return result;
	}

}

import java.io.*;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DownloadServlet")
public class DownloadServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String fileName = req.getParameter("file");
        String path = getServletContext().getRealPath("") +
                "uploads" + File.separator + fileName;

        File file = new File(path);

        res.setContentType("application/octet-stream");
        res.setHeader("Content-Disposition",
                "attachment; filename=\"" + fileName + "\"");

        FileInputStream fis = new FileInputStream(file);
        OutputStream os = res.getOutputStream();

        byte[] buffer = new byte[4096];
        int bytes;
        while ((bytes = fis.read(buffer)) != -1) {
            os.write(buffer, 0, bytes);
        }

        fis.close();
        os.close();
    }
}

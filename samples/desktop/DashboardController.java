import javafx.fxml.FXML;
import javafx.scene.control.TableView;
import javafx.scene.layout.Pane;

public class DashboardController {
    @FXML
    private TableView<?> transactionTable;
    @FXML
    private Pane chartPane;

    public void initialize() {
        // configurar columnas de la tabla, atajos de teclado, etc.
    }
}
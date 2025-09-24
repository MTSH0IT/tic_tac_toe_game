import 'package:flutter/material.dart';
import 'package:tic_tac_toe/widgets/button_reset_scores.dart';
import 'package:tic_tac_toe/widgets/game_cell.dart';

class TicTacToe extends StatefulWidget {
  const TicTacToe({super.key});

  @override
  State<TicTacToe> createState() => _TicTacToeState();
}

class _TicTacToeState extends State<TicTacToe> {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'X';
  String winner = '';
  int scoreX = 0;
  int scoreO = 0;

  void resetGame() {
    setState(() {
      board = List.filled(9, '');
      currentPlayer = 'X';
      winner = '';
    });
  }

  void Function()? handleTap(int index) {
    if (board[index] == '') {
      setState(() {
        board[index] = currentPlayer;
        if (checkWinner(currentPlayer)) {
          winner = currentPlayer;
          showWinnerDialog();
        } else {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        }
      });
    }
    return null;
  }

  bool checkBoardFull() {
    for (var cell in board) {
      if (cell == '') {
        return false;
      }
    }
    return true;
  }

  handlePlayerGame(int index) {
    handleTap(index);
    if (checkBoardFull()) {
      showWinnerDialog();
    }
  }

  bool checkWinner(String player) {
    const winningCombinations = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var combo in winningCombinations) {
      if (board[combo[0]] == player &&
          board[combo[1]] == player &&
          board[combo[2]] == player) {
        if (player == 'X') {
          scoreX++;
        } else {
          scoreO++;
        }
        return true;
      }
    }
    return false;
  }

  void showWinnerDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.grey.withValues(alpha: 0.4),
          title: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                winner == ""
                    ? Icons.sentiment_satisfied_alt_rounded
                    : Icons.celebration,
                color: winner == "" ? Colors.blue : Colors.amber,
                size: 48,
              ),
              SizedBox(height: 12),
              Text(
                winner == "" ? 'Draw Game!' : 'winner: $winner',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    ).then((_) {
      resetGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('Welcome to Tic Tac Toe!', style: TextStyle(fontSize: 24)),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Score X: ', style: TextStyle(fontSize: 20)),
                  Text(
                    '$scoreX',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 40),
                  Text('Score O: ', style: TextStyle(fontSize: 20)),
                  Text(
                    '$scoreO',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Current Player: ', style: TextStyle(fontSize: 20)),
                  Text(
                    currentPlayer,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: board.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => handlePlayerGame(index),
                    child: GameCell(cellValue: board[index]),
                  );
                },
              ),
              SizedBox(height: 30),
              ButtonResetScores(
                onPressed: () {
                  setState(() {
                    scoreO = 0;
                    scoreX = 0;
                    resetGame();
                  });
                },
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

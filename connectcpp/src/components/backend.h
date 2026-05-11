#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QQmlEngine>

class Backend : public QObject {
  Q_OBJECT
  QML_ELEMENT
  QML_SINGLETON

  Q_PROPERTY(QString introductionText READ introductionText WRITE
                 setIntroductionText NOTIFY introductionTextChanged FINAL)

 public:
  explicit Backend(QObject* parent = nullptr);

  QString introductionText() const;
  void setIntroductionText(const QString& newIntroductionText);

 signals:
  void introductionTextChanged();

 private:
  QString m_introductionText = QStringLiteral("Hello World");
};

#endif  // BACKEND_H

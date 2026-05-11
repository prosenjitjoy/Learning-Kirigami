#include "backend.h"

Backend::Backend(QObject* parent) : QObject{parent} {}

QString Backend::introductionText() const { return m_introductionText; }

void Backend::setIntroductionText(const QString& newIntroductionText) {
  if (m_introductionText == newIntroductionText) {
    return;
  }
  m_introductionText = newIntroductionText;
  emit introductionTextChanged();
}

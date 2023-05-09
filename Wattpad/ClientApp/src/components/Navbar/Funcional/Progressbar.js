import React from "react";

export default function Progressbar({ progress }) {
  return <div className="progressBar" style={{ width: `${progress}%` }} />;
}

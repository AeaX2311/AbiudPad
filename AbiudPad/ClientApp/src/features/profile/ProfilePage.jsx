import { Container } from "@mui/material";
import { useAuth } from "../auth/AuthContext";
import ProfileHeader from "./ProfileHeader";
import ProfileDetails from "./ProfileDetails";

export default function ProfilePage() {
  const { user } = useAuth();

  return (
    <div>
      <div className="centered">
        <ProfileHeader user={user} />
      </div>
      <Container maxWidth="lg">
        <ProfileDetails />
      </Container>
    </div>
  );
}

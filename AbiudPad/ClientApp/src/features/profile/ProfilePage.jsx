import { Container } from "@mui/material";
import { useAuth } from "../auth/AuthContext";
import ProfileHeader from "./ProfileHeader";
import ProfileDetails from "./ProfileDetails";

export default function ProfilePage() {
  const { user } = useAuth();

  return (
    <div>
      <div className="centered">
        <ProfileHeader name={user.name} subtitle={user.email} />
      </div>
      <Container maxWidth="lg">
        <ProfileDetails />
      </Container>
    </div>
  );
}

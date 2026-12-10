USE [Wattpad]
GO

-- Agregar "Libro" comunidad
INSERT INTO w_usuarios(nombre, correo_electronico, fecha_nacimiento, contrasenia, tipo_usuario) 
VALUES('Wattpad', 'wattpad@wp.com', GETDATE(), 'AQAAAAEAACcQAAAAENX6+0cG0EeHkGsIjO+kI8wKpVA0x1ld2Lu2nubmPZ23mIp+i/8GZMhWQXzc/rjvAQ==', 'A')

INSERT INTO w_libros(id_usuario_autor, nombre, portada_nombre_imagen, estrellas, horas_lectura_estimadas, vistas, descripcion, fecha_modifica)
VALUES(10, 'Community Happenings', 'ComunnityHappenings.jpg', 5, 1, 100, 'Welcome to The Wattpad HQ Community Happenings story! 

We are so glad youre part of our global community. This is the place for readers and writers to come to discover all the things were doing to keep our community connected and inspired. From writer prompts to keep you motivated to weekly reading challenges, youll find it all here.', GETDATE())

INSERT INTO w_categorias(nombre) VALUES ('Wattpad')--16
INSERT INTO w_categorias(nombre) VALUES ('Comunidad')--17
INSERT INTO w_categorias(nombre) VALUES ('Lectura')--18
INSERT INTO w_categorias(nombre) VALUES ('Escritores')--19
INSERT INTO w_categorias(nombre) VALUES ('Tips')--20

INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 16)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 17)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 18)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 19)
INSERT INTO w_libro_categoria_r (id_libro, id_categoria) VALUES(16, 20)

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (1, 16, 'Log in to Win!', 'Hi Wattpadders! O
Want to be rewarded for making Wattpad your daily obsession? Then
this new sweepstake is made just for you.
Want in?
All you have to do is hit a 7-day login streak (aka open the Wattpad
app daily for 7 days) between May 15-28, 2023.
Were giving away 200 prizes of one FREE month of Wattpad
Premium, so you can stay truly immersed in the worlds you love with
zero ad interruptions, unlimited offline stories, and more.
Winners will be selected via a lucky draw at the end of the Log in to WIN
event, and contacted by Wattpad via Direct Message.
If youre reading this, youve already started your streak—just 6 more
days to go! Check back into the app or wattpad.com daily and youre
all set.
Got questions? Weve got answers over at our Help Center.
Details and full Terms and Conditions are below, so take a look! In the
meantime, well see you tomorrow. And the day after that. And the day
after that. You get the picture.
Happy reading!
Eligibility:
To be eligible for winning a prize, participants must be located in the
United States and aged 18 or over.
THE WATTPAD Reading Event- Login Streak
OFFICIAL SWEEPSTAKES RULES
NO PURCHASE NECESSARY TO ENTER OR WIN.
By entering the WATTPAD Reading Event - Login Streak (the
"Sweepstakes"), entrants agree to abide by these Official Rules. The
decisions of the Sponsor with respect to all aspects of the Sweepstakes
are final. The information you provide will only be used to administer
the Sweepstakes in accordance with the Sponsors privacy policy. Any
questions, comments or complaints regarding the Sweepstakes must be
directed to the Sponsor.
I. SWEEPSTAKES PERIOD: This Sweepstakes is governed by these official
Sweepstakes rules (the "Official Rules"). VOID WHERE PROHIBITED. The
Sweepstakes is sponsored by Wattpad Corp. (the "Sponsor"). The
Sweepstakes starts at 9:00:00 am EST on May 15, 2023 and closes at
11:59:59 EST on May 28, 2023 (the "Sweepstakes Period").
2. ELIGIBILITY: The Sweepstakes is open to entrants from the United
States, subject to applicable laws in any jurisdiction. Entrants must be
18 years of age or older at the time of entry. Employees of the Sponsor,
its affiliated partners, agents, distributors, its advertising or promotional
agencies, or the independent contest organization (such entities,
collectively, the " Promotion Entities") or members of any such
employees immediate family (regardless of where they live) or persons
with whom such employees reside (whether related or not) are
ineligible to enter or win. "Immediate family" includes spouses or
domestic partners and parents, siblings, children and their spouses and
domestic artners.
3. HOW TO ENTER: Wattpad will post an announcement of the WATTPA
Reading Event - Login Streak Sweepstakes on the Community
Happenings chapter ("Log in to WIN") on the@wattpad profile on
Wattpad. To be entered into the Sweepstakes, entrants must log into
Wattpad.com or the Wattpad app every day for seven (7) consecutive
days during the Sweepstakes Period.
4. ENTRIES: Each seven (7) day login streak shall herein be individually
referred to as an "Entry" and collectively as "Entries"). There is a limit o
one Entry per Wattpad ID and associated email address. Any person
who is found to have entered in a fashion not sanctioned by these
Official Rules will be disqualified. Proof of transmission (screenshots or
captures, etc.) does not constitute proof of delivery. Entries generated
by script, macro, robotic, programmed, or any other automated means
are prohibited and will be disqualified. The Sponsor will not be
responsible for late, lost, illegible, falsified, damaged, misdirected,
mutilated, garbled or incomplete Entries, which will be void. Entries
must be received by 11:59:59 EST on May 28, 2023 (the "Sweepstakes
End Date"). Any Entries that do not satisfy the requirements set out in
these Official Rules will be ineligible for entry into the Sweepstakes. By
entering the Sweepstakes, you affirm that you have read, understand
and agree to the Official Rules, acceptance of the Prizes (see rule 5) as
awarded, without substitution, and releasing the Sponsor, its dealers,
agents, affiliated and related companies, advertising and promotional
agencies, the independent contest organization and their respective
shareholders, directors, officers, employees, agents, dealers,
representatives, successors and assigns (collectively, the "Releasees")
from any liability in connection with the Prizes or this Sweepstakes.
5. WINNERS LIST: For the winners list, send a self-addressed, stamped
envelope by July 9, 2023 to: Wattpads Survey Sweepstakes Marketing
Department, 36 Wellington St. E, Suite 200, Toronto Ontario, M5E IC7.
The winners list to be available after July 9, 2023.
6. USE OF DATA: Sponsor respects your right to privacy. Personal
information collected from entrants will only be used by the Sponsor to
administer the Sweepstakes and, only if consent is given at the time of
entry, to provide the entrants with information regarding upcoming
promotions and/or events from the Sponsor and its affiliates. By
entering the Sweepstakes, all entrants consent to the manner of
collection, use and disclosure of personal information as set out in the
Sponsors privacy policy, which is available at
https://policies.wattpad.com/privacy/
7. SPONSOR: Wattpad Corp., 36 Wellington Street East, Suite 200,
Toronto, Ontario M5E IC7.');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (2, 16, '10 things to do in your first month on Wattpad', 'Wattpad is where stories live. Its a place where visionaries, like you,
come to read, write, explore, and create without limits. You made it
here, and we couldnt be happier to have you join our global community
of more than 90 million people.
Now that youre here, where to begin? We know that joining a new
community can be intimidating. Theres so much to read, so much to
explore, and so many different ways to be a part of Wattpad. To make
things easier, weve compiled a bucket list of 10 things you can do in
your first month with us.
1. Customize your profile
Express yourself by customizing your Wattpad profile through changing
your profile name, background banner, and profile picture. These
visuals are part of yourstory here on Wattpad. They help you form
authentic connections within the community. Attract more people to
your profile by uploading an interesting profile picture, creating a clever
and positive name, using an attractive background image, and creating
a banner. Think of your Wattpad profile design as an extension of who
you are. Just remember to keep your personal information safe—and to
only use imagery you own the rights to.
2. Read, read, and read some more
Reading is the crux of the Wattpad experience. While it might seem
obvious to get reading, its important to keep your momentum from day
one in the community, so that we can keep tailoring your feed to your
growing and changing interests. Youll see a collection of stories
handpicked for you on your homepage, which is a great place to get
started. The Welcome to Wattpad Reading List features some timeless
Wattpad classics, as well as fresh stories for you to explore.
3. Search for your new favorite reads
With more than 665 million story uploads and counting, finding the
perfect story for you to read can be an overwhelming task. But you have
your preferences, and we have special search tools that help you narrow
down your next read with ease. You can choose from a variety of Tags,
from Diverse Litto Fantasy, by tapping the Search icon at the bottom of
the screen. If you want something even more specific beyond genre, you
can enter your Search term and switch results between Stories, Tags,
Reading Lists and Profiles on the results screen. You can also tap the
Filters icon on the results screen to narrow down your search by length,
completion status and more.
4. Build your collection
Just like your favorite music playlist, you can build your perfect Library
on Wattpad. Add as many stories as your heart desires to your Library or
customize a personal Reading List. Going on a trip where wifi will be hit
and miss or worried about losing your data? No problem. You can save
stories for offline reading by tapping the cloud underneath the Story
Cover in your Library.
5. Share your thoughts by commenting
Tons of people love Wattpad because of their ability to directly support
writers they love and relate to other readers obsessing over the same
stories as them. One way to do that and be an active member of the
community is through commenting. To comment, all you have to do is
hit the plus icon next to the story text or highlight a quote from the story
and select Comment. Try it out by commenting "FTR" (First Time
Reader) on a new story that has you hooked!
Not quite ready to write a comment of your own? Ease into the
community by liking some of your favourite comments! Whether a
comment has you laughing, or theyve pulled a thought right out of you
head, you can share your appreciation by hitting the little heart beside
the comment. Like out loud. Connection in the comment section is only
a tap away!
6. React in real time
You might be reading alone in your bedroom, but youre never truly
alone on Wattpad with Reactions. Did you get to the scary part? Did the
two main characters share their first kiss? Reactions make it easy and
fun to share your real-time feelings on whats happening in a story. To
share a Reaction, tap the plus icon as you would to comment and select
a Reaction sticker from the display bar at the top of your screen. This is
available on both iOS and Android devices.
7. Follow your favorites
Never miss out on a new upload from your favorite writers by following
them to get notified when they post new stories or announcements.
Following is easy: Simply open the writers profile and tap the Follow
button underneath their profile picture. Try it out by following
@wattpad!
8. Support your favorite writers with Coins
Feeling heartbroken over finishing your favorite story? Theres always
more to unlock with Exclusive Chapters to prolong your reading
obsession. Want a guaranteed hot read handpicked by Wattpads
editorial experts? Unlock Paid Stories. All you need to do is buy a Coin
pack by navigating to your Profile and tapping the plus icon next to you
Coins balance. Each time you unlock chapters or stories with Coins, you
directly support writers who create the stories you love.
9. Start writing
Bring those incredible stories in your mind to life by sharing them with
the world. Start working on your written masterpiece by tapping the
pencil icon at the bottom of the Home Page. From there, you can create
a new story or check out some helpful Writer Resources to kickstart you
writing journey here on Wattpad.
10. Stay up-to-date
The best way to stay in-the-know about all things Wattpad is by
following us on Twitter, Instagram, and TikTok.
Let us know what other tips and tricks you think new Wattpadders
should know in the comments!
Updated: January 24, 2023');

INSERT INTO w_capitulos (id_capitulo, id_libro, titulo, contenido) 
VALUES (3, 16, 'May 12th 2021 - Your Community Needs You', 'Hi Wattpadders,
Your Community Needs You! (insert obligatory picture of stern looking
person in top hat pointing out of the screen).
0k, maybe that was a little too serious, but we wanted to let you know
that submissions to join our crew of Ambassadors are cu rrently open
again (closing in early June). Were looking for more wonderful
members of the Wattpad community to join the team. Are you in?
Never heard of the Ambassadors before? Then please read on and well
let you in on one of our coolest opportunities...
Who are the Ambassadors?
The Ambassadors are our dedicated team of volunteers, sourced
directly from the Wattpad community. The team are 750 people, from 75
countries and speak 70+ languages between them and represent all
aspects of our diverse family. They make up a worldwide team of
volunteers who help Wattpad with the day-to-day running of our
community.
Our Ambassadors are involved in every aspect of what we do, and have
a considerable impact on the Wattpad Community, each other, and
what we do here at Wattpad — build stories and worlds that people love.
The team has been supporting Wattpad for eleven years now. For more
than a decade, theyve helped us better connect with the community
because they are of the community.

What do they do?
The aim of the Ambassador Program is to encourage a fun-loving and
engaged community that supports the millions of Wattpadders who
read and write here every day.
To do that, we have four main roles our Ambassadors fill:
Content- The Content team is passionate about all things story related.
They dive deep into the story archives on Wattpad and help us make
sure that people are discovering even the most hidden gems. They also
help us to find and remove plagiarised and other banned content by
working closely with our Trust and Safety team and reporting any issues
they find.
Engagement- The Engagement team is dedicated to connecting readers
and writers through storytelling. They continuously experiment with
new ideas to bring Wattpadders together on our various Ambassador
run profiles. These Ambassadors love talking to people and engaging
Wattpad users through contests, activities, and social media.
Data - The Data team works closely with members of Wattpads own
data team, and help us annotate data using machine-learning
technology, which provides insight into story DNA and information on
what makes each story unique. This team helps take note of anything
from story genres and themes, to grammar style and character
personas, which in turn become direct inputs that teach or validate the
machine. The Data team gets an up-close-and-personal look at what
machine-learning models Wattpad is building and constantly works
with us to improve things for our users.
Outreach - The Outreach team is dedicated to helping writers, whether
theyre just starting out on Wattpad or have been here for a while and
need some direction. This team of enthusiastic, positive individuals
reach out to writers and help guide them in their Wattpad journey.

How does it work?
The Ambassador Program has three cycles per year that last four
months each. With each cycle, we recruit and train new Ambassadors
from all over the world. At the end of each cycle, current Ambassadors
who do not wish to continue in the role graduate and move out of the
program to become Alumni. Some members of the team have been
badged up and volunteering for eight years and counting!
We are constantly looking to diversify the team and build our
knowledge. With each new cycle, we seek people with different interests
and skill sets.');


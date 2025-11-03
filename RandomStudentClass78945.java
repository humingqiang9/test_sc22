public class RandomStudentClass78945 {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public RandomStudentClass78945(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter和Setter方法
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public String getMajor() {
        return major;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public double getGpa() {
        return gpa;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 业务方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }

    public void study(int hours) {
        System.out.println(name + " 学习了 " + hours + " 小时");
        if (hours > 5) {
            gpa += 0.1; // 学习时间长可以略微提高GPA
            if (gpa > 4.0) {
                gpa = 4.0; // GPA上限为4.0
            }
        }
    }

    public static void main(String[] args) {
        // 创建一个学生对象进行测试
        RandomStudentClass78945 student = new RandomStudentClass78945("张三", 20, "2021001", "计算机科学", 3.6);
        
        // 显示学生信息
        student.displayInfo();
        
        // 检查是否为优秀学生
        System.out.println("是否为优秀学生: " + student.isExcellentStudent());
        
        // 获取成绩等级
        System.out.println("成绩等级: " + student.getGradeLevel());
        
        // 学习一段时间
        student.study(6);
        
        // 显示更新后的GPA
        System.out.println("学习后GPA: " + student.getGpa());
    }
}